import 'dart:developer' show log;

import 'package:bloc_demo_project/feature/products/domain/entities/products_list_local.dart'
    show ProductListLocal;
import 'package:bloc_demo_project/feature/products/domain/use_cases/product_use_cases.dart'
    show ProductsUseCase;
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/event/products_list_event.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/state/products_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constants/common_enums.dart' show ListGetType;

class ProductsListBloc extends Bloc<ProductsListEvent, ProductsListState> {
  final ProductsUseCase _productsUseCase;
  
  ProductsListBloc({required ProductsUseCase productsUseCase})
      : _productsUseCase = productsUseCase,
        super(const ProductsListState.initial()) {
    
    on<ProductsListEvent>((event, emit) async {
      await event.when(
        initial: () async => emit(const ProductsListState.initial()),
        getList: (listGetState) async {
          await _getProductsList(emit, listGetState);
        },
        selectProduct: (index) async {
          await _selectProduct(emit, index);
        },
        refreshList: () async {
          await _getProductsList(emit, ListGetType.isFromStart);
        },
      );
    });

    // Trigger initial load
    if (state is ProductsListInitial) {
      Future.microtask(() {
        add(ProductsListEvent.getList(listGetState: ListGetType.isFromStart));
      });
    }
  }

  _getProductsList(
    Emitter<ProductsListState> emit,
    ListGetType listGetState,
  ) async {
    List<ProductListLocal> currentList = state.maybeWhen(
      success: (products, _, maxReached) => products,
      orElse: () => [],
    );
    
    bool maxReached = state.maybeWhen(
      success: (products, _, maxReached) => maxReached,
      orElse: () => false,
    );

    if (listGetState == ListGetType.isFromPagination) {
      emit(ProductsListState.loadingMore(isLoadingMore: true));
    } else {
      emit(ProductsListState.loading(isLoading: true));
    }

    final products = await _productsUseCase.getProductsList(
      queryParams: {"limit": 15, "offset": currentList.length},
      pathParams: '',
    );

    if (listGetState == ListGetType.isFromPagination) {
      emit(ProductsListState.loadingMore(isLoadingMore: false));
    } else {
      emit(ProductsListState.loading(isLoading: false));
    }

    final result = products.fold(
      (failure) => ProductsListState.failure(error: failure.message),
      (newItems) {
        if (newItems.isEmpty) {
          maxReached = true;
        } else {
          maxReached = false;
        }
        final merged = [...currentList, ...newItems];
        return ProductsListState.success(
          products: merged,
          listGetState: listGetState,
          maxReached: maxReached,
        );
      },
    );

    emit(result);
  }

  _selectProduct(Emitter<ProductsListState> emit, int index) async {
    log('selectProduct: $index');
    
    final currentState = state;
    if (currentState is! ProductsListSuccess) {
      log('Cannot select product: Current state is ${currentState.runtimeType}, expected ProductsListSuccess');
      return;
    }
    
    if (currentState.products.isEmpty) {
      log('Cannot select product: Products list is empty');
      return;
    }
    
    if (index < 0 || index >= currentState.products.length) {
      log('Cannot select product: Index $index is out of bounds for list of length ${currentState.products.length}');
      return;
    }
    
    List<ProductListLocal> products = currentState.products;
    bool maxReached = currentState.maxReached;
    ListGetType listGetState = currentState.listGetState;
    
    List<ProductListLocal> updatedProducts = List.from(products);
    updatedProducts[index] = updatedProducts[index].copyWith(
      isSelected: !(updatedProducts[index].isSelected),
    );
    
    log('Successfully updated product at index $index');
    
    emit(
      ProductsListState.success(
        products: updatedProducts,
        listGetState: listGetState,
        maxReached: maxReached,
      ),
    );
  }
}

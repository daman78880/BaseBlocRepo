import 'dart:developer' show log;

import 'package:bloc_demo_project/feature/products/domain/entities/products_list_local.dart'
    show ProductListLocal;
import 'package:bloc_demo_project/feature/products/domain/use_cases/product_use_cases.dart'
    show ProductsUseCase;
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/event/products_list_event.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/state/products_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constants/common_enums.dart'
    show ListGetType, LoadingStatus;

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
    late ProductsListSuccess currentState;
    if (state is ProductsListSuccess) {
      currentState = state as ProductsListSuccess;
    } else {
      currentState = ProductsListSuccess(
        status: LoadingStatus.initial,
        products: [],
        currentPage: 0,
        hasReachedMax: false,
        listGetState: listGetState,
      );
    }

    if (listGetState == ListGetType.isFromPagination) {
      emit(currentState.copyWith(status: LoadingStatus.loadingMore));
    } else {
      emit(currentState.copyWith(status: LoadingStatus.loading));
    }
    // await Future.delayed(const Duration(seconds: 1));
    final products = await _productsUseCase.getProductsList(
      queryParams: {"limit": 15, "offset": currentState.products.length},
      pathParams: '',
    );
    // await Future.delayed(const Duration(seconds: 1));
    // emit(ProductsListState.failure(error: 'Testing'));
    // return;
    final result = products.fold(
      (failure) {
        if (listGetState == ListGetType.isFromPagination) {
          return ProductsListState.success(
            products: currentState.products,
            listGetState: listGetState,
            hasReachedMax: currentState.hasReachedMax,
            status: LoadingStatus.failure,
            currentPage: currentState.currentPage,
            paginationErrorMsg: failure.message,
          );
        } else {
          return ProductsListState.failure(error: failure.message);
        }
      },
      (newItems) {
        if (newItems.isEmpty) {
          currentState = currentState.copyWith(hasReachedMax: true);
        } else {
          currentState = currentState.copyWith(hasReachedMax: false);
        }
        final merged = [...currentState.products, ...newItems];
        if (currentState.products.length >= 15 && false) {
          return ProductsListState.success(
            products: currentState.products,
            listGetState: listGetState,
            hasReachedMax: currentState.hasReachedMax,
            status: LoadingStatus.failure,
            currentPage: currentState.currentPage,
            paginationErrorMsg: 'Testing',
          );
        }
        return ProductsListState.success(
          products: merged,
          listGetState: listGetState,
          hasReachedMax: currentState.hasReachedMax,
          status: LoadingStatus.success,
          currentPage: currentState.currentPage,
        );
      },
    );
    await Future.delayed(const Duration(seconds: 1));
    emit(result);
  }

  _selectProduct(Emitter<ProductsListState> emit, int index) async {
    log('selectProduct: $index');

    final currentState = state;
    if (currentState is! ProductsListSuccess) {
      log(
        'Cannot select product: Current state is ${currentState.runtimeType}, expected ProductsListSuccess',
      );
      return;
    }

    if (currentState.products.isEmpty) {
      log('Cannot select product: Products list is empty');
      return;
    }

    if (index < 0 || index >= currentState.products.length) {
      log(
        'Cannot select product: Index $index is out of bounds for list of length ${currentState.products.length}',
      );
      return;
    }

    List<ProductListLocal> products = currentState.products;
    bool hasReachedMax = currentState.hasReachedMax;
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
        hasReachedMax: hasReachedMax,
        status: currentState.status,
        currentPage: currentState.currentPage,
      ),
    );
  }
}

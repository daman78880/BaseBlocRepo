import 'dart:developer' show log;

import 'package:bloc_demo_project/core/network/connection_checker.dart'
    show ConnectionChecker;
import 'package:bloc_demo_project/feature/products/domain/entities/product_list_local.dart'
    show ProductListLocal;
import 'package:bloc_demo_project/feature/products/domain/use_cases/product_use_cases.dart'
    show ProductsUseCase;
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/event/products_list_event.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/products_list_bloc/state/products_list_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../../core/constants/common_enums.dart'
    show ListGetType, LoadingStatus;

// class ProductsListBloc extends Bloc<ProductsListEvent, ProductsListState> {
//   final ProductsUseCase _productsUseCase;

//   ProductsListBloc({required ProductsUseCase productsUseCase})
//     : _productsUseCase = productsUseCase,
//       super(const ProductsListState.initial()) {
//     on<ProductsListEvent>((event, emit) async {
//       await event.when(
//         initial: () async => emit(const ProductsListState.initial()),
//         getList: (listGetState) async {
//           await _getProductsList(emit, listGetState);
//         },
//         selectProduct: (index) async {
//           await _selectProduct(emit, index);
//         },
//         refreshList: () async {
//           await _getProductsList(emit, ListGetType.isFromStart);
//         },
//       );
//     });

//     // Trigger initial load
//     if (state is ProductsListInitial) {
//       Future.microtask(() {
//         add(ProductsListEvent.getList(listGetState: ListGetType.isFromStart));
//       });
//     }
//   }

//   _getProductsList(
//     Emitter<ProductsListState> emit,
//     ListGetType listGetState,
//   ) async {
//     late ProductsListSuccess currentState;
//     if (state is ProductsListSuccess) {
//       currentState = state as ProductsListSuccess;
//     } else {
//       currentState = ProductsListSuccess(
//         status: LoadingStatus.initial,
//         products: [],
//         currentPage: 0,
//         hasReachedMax: false,
//         listGetState: listGetState,
//       );
//     }

//     if (listGetState == ListGetType.isFromPagination) {
//       emit(currentState.copyWith(status: LoadingStatus.loadingMore));
//     } else {
//       emit(currentState.copyWith(status: LoadingStatus.loading));
//     }
//     // await Future.delayed(const Duration(seconds: 1));
//     final products = await _productsUseCase.getProductsList(
//       queryParams: {"limit": 15, "offset": currentState.products.length},
//       pathParams: '',
//     );
//     // await Future.delayed(const Duration(seconds: 1));
//     // emit(ProductsListState.failure(error: 'Testing'));
//     // return;
//     final result = products.fold(
//       (failure) {
//         if (listGetState == ListGetType.isFromPagination) {
//           return ProductsListState.success(
//             products: currentState.products,
//             listGetState: listGetState,
//             hasReachedMax: currentState.hasReachedMax,
//             status: LoadingStatus.failure,
//             currentPage: currentState.currentPage,
//             paginationErrorMsg: failure.message,
//           );
//         } else {
//           return ProductsListState.failure(error: failure.message);
//         }
//       },
//       (newItems) {
//         if (newItems.isEmpty) {
//           currentState = currentState.copyWith(hasReachedMax: true);
//         } else {
//           currentState = currentState.copyWith(hasReachedMax: false);
//         }
//         final merged = [...currentState.products, ...newItems];
//         if (currentState.products.length >= 15 && false) {
//           return ProductsListState.success(
//             products: currentState.products,
//             listGetState: listGetState,
//             hasReachedMax: currentState.hasReachedMax,
//             status: LoadingStatus.failure,
//             currentPage: currentState.currentPage,
//             paginationErrorMsg: 'Testing',
//           );
//         }
//         return ProductsListState.success(
//           products: merged,
//           listGetState: listGetState,
//           hasReachedMax: currentState.hasReachedMax,
//           status: LoadingStatus.success,
//           currentPage: currentState.currentPage,
//         );
//       },
//     );
//     await Future.delayed(const Duration(seconds: 1));
//     emit(result);
//   }

//   _selectProduct(Emitter<ProductsListState> emit, int index) async {
//     log('selectProduct: $index');

//     final currentState = state;
//     if (currentState is! ProductsListSuccess) {
//       log(
//         'Cannot select product: Current state is ${currentState.runtimeType}, expected ProductsListSuccess',
//       );
//       return;
//     }

//     if (currentState.products.isEmpty) {
//       log('Cannot select product: Products list is empty');
//       return;
//     }

//     if (index < 0 || index >= currentState.products.length) {
//       log(
//         'Cannot select product: Index $index is out of bounds for list of length ${currentState.products.length}',
//       );
//       return;
//     }

//     List<ProductListLocal> products = currentState.products;
//     bool hasReachedMax = currentState.hasReachedMax;
//     ListGetType listGetState = currentState.listGetState;

//     List<ProductListLocal> updatedProducts = List.from(products);
//     updatedProducts[index] = updatedProducts[index].copyWith(
//       isSelected: !(updatedProducts[index].isSelected),
//     );

//     log('Successfully updated product at index $index');

//     emit(
//       ProductsListState.success(
//         products: updatedProducts,
//         listGetState: listGetState,
//         hasReachedMax: hasReachedMax,
//         status: currentState.status,
//         currentPage: currentState.currentPage,
//       ),
//     );
//   }
// }

class ProductsListBloc extends Bloc<ProductsListEvent, ProductsListState> {
  final ProductsUseCase _productsUseCase;
  static const int _pageSize = 15;
  final ConnectionChecker _connectionChecker;
  ProductsListBloc({
    required ProductsUseCase productsUseCase,
    required ConnectionChecker connectionChecker,
  }) : _productsUseCase = productsUseCase,
       _connectionChecker = connectionChecker,
       super(const ProductsListState.initial()) {
    on<ProductsListEvent>((event, emit) async {
      await event.when(
        initial: () async => _handleInitial(emit),
        getList: (listGetState) async => _handleGetList(emit, listGetState),
        selectProduct: (index) async => _handleSelectProduct(emit, index),
        refreshList: () async => _handleRefreshList(emit),
      );
    });

    _triggerInitialLoad();
  }

  // Single Responsibility: Handle initial state
  void _handleInitial(Emitter<ProductsListState> emit) {
    emit(const ProductsListState.initial());
  }

  // Single Responsibility: Handle get list event
  Future<void> _handleGetList(
    Emitter<ProductsListState> emit,
    ListGetType listGetState,
  ) async {
    try {
      final currentState = _getCurrentStateSafely();
      final internetConnected = (await _connectionChecker.isConnected);
      print(
        'No internet connection t1 internetConnected $internetConnected and ${currentState?.listGetState}',
      );
      if (!_shouldLoadMoreData(currentState, listGetState)) return;
      if (!internetConnected &&
          currentState?.listGetState == ListGetType.isFromPagination) {
        print('No internet connection t2');
        emit(
          ProductsListSuccess(
            status: LoadingStatus.failure,
            paginationErrorMsg: 'No internet connection',
            products: currentState?.products ?? [],
            listGetState: ListGetType.isFromPagination,
            currentPage: currentState?.currentPage ?? 0,
            hasReachedMax: currentState?.hasReachedMax ?? false,
          ),
        );
        return;
      }
      print('No internet connection t3');
      await _loadProducts(emit, currentState, listGetState);
    } catch (e) {
      log('Error in _handleGetList: $e');
      emit(ProductsListState.failure(error: 'Failed to load products'));
    }
  }

  // Single Responsibility: Handle product selection
  Future<void> _handleSelectProduct(
    Emitter<ProductsListState> emit,
    int index,
  ) async {
    try {
      final currentState = _getCurrentStateSafely();
      if (currentState == null) return;

      final updatedProducts = _updateProductSelection(
        currentState.products,
        index,
      );

      emit(
        _createSuccessState(
          products: updatedProducts,
          currentState: currentState,
        ),
      );
    } catch (e) {
      log('Error in _handleSelectProduct: $e');
    }
  }

  // Single Responsibility: Handle refresh list
  Future<void> _handleRefreshList(Emitter<ProductsListState> emit) async {
    await _handleGetList(emit, ListGetType.isFromRefresh);
  }

  // Single Responsibility: Trigger initial load
  void _triggerInitialLoad() {
    if (state is ProductsListInitial) {
      Future.microtask(() {
        add(ProductsListEvent.getList(listGetState: ListGetType.isFromStart));
      });
    }
  }

  // Single Responsibility: Get current state safely
  ProductsListSuccess? _getCurrentStateSafely() {
    if (state is ProductsListSuccess) {
      return state as ProductsListSuccess;
    }
    return null;
  }

  // Single Responsibility: Check if should load more data
  bool _shouldLoadMoreData(
    ProductsListSuccess? currentState,
    ListGetType listGetState,
  ) {
    if (currentState == null) return true;

    if (listGetState == ListGetType.isFromPagination) {
      return !currentState.hasReachedMax &&
          currentState.status != LoadingStatus.loadingMore;
    }

    return true;
  }

  // Single Responsibility: Load products from API
  Future<void> _loadProducts(
    Emitter<ProductsListState> emit,
    ProductsListSuccess? currentState,
    ListGetType listGetState,
  ) async {
    final isPagination = listGetState == ListGetType.isFromPagination;

    // Emit loading state
    emit(_createLoadingState(currentState, listGetState, isPagination));

    try {
      final result = await _fetchProducts(currentState, listGetState);
      emit(result);
    } catch (e) {
      log('Error loading products: $e');
      emit(
        _createErrorState(
          currentState,
          listGetState,
          isPagination,
          e.toString(),
        ),
      );
    }
  }

  // Single Responsibility: Fetch products from use case
  Future<ProductsListState> _fetchProducts(
    ProductsListSuccess? currentState,
    ListGetType listGetState,
  ) async {
    var currentProducts = <ProductListLocal>[];
    int offset = 0;
    if (listGetState == ListGetType.isFromRefresh ||
        listGetState == ListGetType.isFromStart) {
      currentState = currentState?.copyWith(products: []);
    } else {
      currentProducts = currentState?.products ?? [];
      offset = currentProducts.length;
    }
    print('listGetState: offSett $offset');

    final products = await _productsUseCase.getProductsList(
      queryParams: {"limit": _pageSize, "offset": offset},
      pathParams: '',
    );

    return products.fold(
      (failure) => _handleFailure(currentState, listGetState, failure),
      (newItems) => _handleSuccess(currentState, listGetState, newItems),
    );
  }

  // Single Responsibility: Handle API failure
  ProductsListState _handleFailure(
    ProductsListState? currentState,
    ListGetType listGetState,
    dynamic failure,
  ) {
    if (listGetState == ListGetType.isFromPagination &&
        currentState is ProductsListSuccess) {
      return currentState.copyWith(
        status: LoadingStatus.failure,
        paginationErrorMsg: failure.message,
      );
    }
    return ProductsListState.failure(error: failure.message);
  }

  // Single Responsibility: Handle API success
  ProductsListState _handleSuccess(
    ProductsListState? currentState,
    ListGetType listGetState,
    List<ProductListLocal> newItems,
  ) {
    final currentSuccessState = currentState as ProductsListSuccess?;
    final currentProducts = currentSuccessState?.products ?? [];

    final hasReachedMax = newItems.isEmpty;
    final mergedProducts = [...currentProducts, ...newItems];

    return ProductsListState.success(
      products: mergedProducts,
      listGetState: listGetState,
      hasReachedMax: hasReachedMax,
      status: LoadingStatus.success,
      currentPage: _calculateCurrentPage(mergedProducts.length),
    );
  }

  // Single Responsibility: Calculate current page
  int _calculateCurrentPage(int totalProducts) {
    return (totalProducts / _pageSize).ceil();
  }

  // Single Responsibility: Create loading state
  ProductsListState _createLoadingState(
    ProductsListState? currentState,
    ListGetType listGetState,
    bool isPagination,
  ) {
    if (currentState is ProductsListSuccess) {
      return currentState.copyWith(
        status:
            isPagination ? LoadingStatus.loadingMore : LoadingStatus.loading,
      );
    }

    return ProductsListState.success(
      status: isPagination ? LoadingStatus.loadingMore : LoadingStatus.loading,
      products: [],
      currentPage: 0,
      hasReachedMax: false,
      listGetState: listGetState,
    );
  }

  // Single Responsibility: Create error state
  ProductsListState _createErrorState(
    ProductsListState? currentState,
    ListGetType listGetState,
    bool isPagination,
    String error,
  ) {
    if (isPagination && currentState is ProductsListSuccess) {
      return currentState.copyWith(
        status: LoadingStatus.failure,
        paginationErrorMsg: error,
      );
    }
    return ProductsListState.failure(error: error);
  }

  // Single Responsibility: Update product selection
  List<ProductListLocal> _updateProductSelection(
    List<ProductListLocal> products,
    int index,
  ) {
    if (index < 0 || index >= products.length) {
      log('Invalid index: $index for products length: ${products.length}');
      return products;
    }

    final updatedProducts = List<ProductListLocal>.from(products);
    updatedProducts[index] = updatedProducts[index].copyWith(
      isSelected: !(updatedProducts[index].isSelected),
    );

    log('Successfully updated product at index $index');
    return updatedProducts;
  }

  // Single Responsibility: Create success state
  ProductsListState _createSuccessState({
    required List<ProductListLocal> products,
    required ProductsListSuccess currentState,
  }) {
    return ProductsListState.success(
      products: products,
      listGetState: currentState.listGetState,
      hasReachedMax: currentState.hasReachedMax,
      status: currentState.status,
      currentPage: currentState.currentPage,
    );
  }
}

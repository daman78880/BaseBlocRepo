import 'dart:developer' show log;

import 'package:bloc_demo_project/feature/products/domain/use_cases/product_use_cases.dart'
    show ProductsUseCase;
import 'package:bloc_demo_project/feature/products/presentation/bloc/product_detail_bloc/event/product_detail_event.dart';
import 'package:bloc_demo_project/feature/products/presentation/bloc/product_detail_bloc/state/product_detail_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  final ProductsUseCase _productsUseCase;
  
  ProductDetailBloc({required ProductsUseCase productsUseCase})
      : _productsUseCase = productsUseCase,
        super(const ProductDetailState.initial()) {
    
    on<ProductDetailEvent>((event, emit) async {
      await event.when(
        initial: () async => emit(const ProductDetailState.initial()),
        getProductDetail: (id) async {
          await _getProductDetail(emit, id);
        },
        refresh: () async {
          // Refresh current product if we have one
          final currentState = state;
          if (currentState is ProductDetailSuccess) {
            await _getProductDetail(emit, currentState.product.id??0);
          }
        },
      );
    });
  }

  _getProductDetail(Emitter<ProductDetailState> emit, int id) async {
    log('Getting product detail for ID: $id');
    
    emit(ProductDetailState.loading(isLoading: true));
    
    String pathParams = '/$id';
    final product = await _productsUseCase.getProductDetail(
      pathParams: pathParams,
    );
    
    final result = product.fold(
      (failure) => ProductDetailState.failure(error: failure.message),
      (product) => ProductDetailState.success(product: product),
    );
    
    emit(result);
  }
}

import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../domain/entities/products_list_local.dart';

part 'product_detail_state.freezed.dart';

@freezed
sealed class ProductDetailState with _$ProductDetailState {
  const factory ProductDetailState.initial() = ProductDetailInitial;

  const factory ProductDetailState.loading({required bool isLoading}) =
      ProductDetailLoading;

  const factory ProductDetailState.success({
    required ProductListLocal product,
  }) = ProductDetailSuccess;

  const factory ProductDetailState.failure({required String error}) =
      ProductDetailFailure;
}

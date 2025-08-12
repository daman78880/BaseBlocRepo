import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../../core/constants/common_enums.dart';
import '../../../../domain/entities/products_list_local.dart';

part 'products_list_state.freezed.dart';

@freezed
sealed class ProductsListState with _$ProductsListState {
  const factory ProductsListState.initial() = ProductsListInitial;
  const factory ProductsListState.success({
    required List<ProductListLocal> products,
    required ListGetType listGetState,
    required LoadingStatus status,
    required int currentPage,
    required bool hasReachedMax,
    String? paginationErrorMsg,
  }) = ProductsListSuccess;

  const factory ProductsListState.failure({required String error}) =
      ProductsListFailure;
}

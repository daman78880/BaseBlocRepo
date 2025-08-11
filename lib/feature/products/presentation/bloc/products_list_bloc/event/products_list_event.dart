import 'package:freezed_annotation/freezed_annotation.dart';
import '../../../../../../core/constants/common_enums.dart';

part 'products_list_event.freezed.dart';

@freezed
sealed class ProductsListEvent with _$ProductsListEvent {
  const factory ProductsListEvent.initial() = ProductsListEventInitial;
  
  const factory ProductsListEvent.getList({
    required ListGetType listGetState,
  }) = ProductsListGetList;
  
  const factory ProductsListEvent.selectProduct({
    required int index,
  }) = ProductsListSelectProduct;
  
  const factory ProductsListEvent.refreshList() = ProductsListRefresh;
}

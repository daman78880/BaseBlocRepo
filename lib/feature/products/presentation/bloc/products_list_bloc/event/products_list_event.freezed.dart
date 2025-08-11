// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_list_event.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsListEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsListEvent()';
}


}

/// @nodoc
class $ProductsListEventCopyWith<$Res>  {
$ProductsListEventCopyWith(ProductsListEvent _, $Res Function(ProductsListEvent) __);
}


/// Adds pattern-matching-related methods to [ProductsListEvent].
extension ProductsListEventPatterns on ProductsListEvent {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductsListEventInitial value)?  initial,TResult Function( ProductsListGetList value)?  getList,TResult Function( ProductsListSelectProduct value)?  selectProduct,TResult Function( ProductsListRefresh value)?  refreshList,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductsListEventInitial() when initial != null:
return initial(_that);case ProductsListGetList() when getList != null:
return getList(_that);case ProductsListSelectProduct() when selectProduct != null:
return selectProduct(_that);case ProductsListRefresh() when refreshList != null:
return refreshList(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductsListEventInitial value)  initial,required TResult Function( ProductsListGetList value)  getList,required TResult Function( ProductsListSelectProduct value)  selectProduct,required TResult Function( ProductsListRefresh value)  refreshList,}){
final _that = this;
switch (_that) {
case ProductsListEventInitial():
return initial(_that);case ProductsListGetList():
return getList(_that);case ProductsListSelectProduct():
return selectProduct(_that);case ProductsListRefresh():
return refreshList(_that);}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductsListEventInitial value)?  initial,TResult? Function( ProductsListGetList value)?  getList,TResult? Function( ProductsListSelectProduct value)?  selectProduct,TResult? Function( ProductsListRefresh value)?  refreshList,}){
final _that = this;
switch (_that) {
case ProductsListEventInitial() when initial != null:
return initial(_that);case ProductsListGetList() when getList != null:
return getList(_that);case ProductsListSelectProduct() when selectProduct != null:
return selectProduct(_that);case ProductsListRefresh() when refreshList != null:
return refreshList(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( ListGetType listGetState)?  getList,TResult Function( int index)?  selectProduct,TResult Function()?  refreshList,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductsListEventInitial() when initial != null:
return initial();case ProductsListGetList() when getList != null:
return getList(_that.listGetState);case ProductsListSelectProduct() when selectProduct != null:
return selectProduct(_that.index);case ProductsListRefresh() when refreshList != null:
return refreshList();case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( ListGetType listGetState)  getList,required TResult Function( int index)  selectProduct,required TResult Function()  refreshList,}) {final _that = this;
switch (_that) {
case ProductsListEventInitial():
return initial();case ProductsListGetList():
return getList(_that.listGetState);case ProductsListSelectProduct():
return selectProduct(_that.index);case ProductsListRefresh():
return refreshList();}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( ListGetType listGetState)?  getList,TResult? Function( int index)?  selectProduct,TResult? Function()?  refreshList,}) {final _that = this;
switch (_that) {
case ProductsListEventInitial() when initial != null:
return initial();case ProductsListGetList() when getList != null:
return getList(_that.listGetState);case ProductsListSelectProduct() when selectProduct != null:
return selectProduct(_that.index);case ProductsListRefresh() when refreshList != null:
return refreshList();case _:
  return null;

}
}

}

/// @nodoc


class ProductsListEventInitial implements ProductsListEvent {
  const ProductsListEventInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListEventInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsListEvent.initial()';
}


}




/// @nodoc


class ProductsListGetList implements ProductsListEvent {
  const ProductsListGetList({required this.listGetState});
  

 final  ListGetType listGetState;

/// Create a copy of ProductsListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListGetListCopyWith<ProductsListGetList> get copyWith => _$ProductsListGetListCopyWithImpl<ProductsListGetList>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListGetList&&(identical(other.listGetState, listGetState) || other.listGetState == listGetState));
}


@override
int get hashCode => Object.hash(runtimeType,listGetState);

@override
String toString() {
  return 'ProductsListEvent.getList(listGetState: $listGetState)';
}


}

/// @nodoc
abstract mixin class $ProductsListGetListCopyWith<$Res> implements $ProductsListEventCopyWith<$Res> {
  factory $ProductsListGetListCopyWith(ProductsListGetList value, $Res Function(ProductsListGetList) _then) = _$ProductsListGetListCopyWithImpl;
@useResult
$Res call({
 ListGetType listGetState
});




}
/// @nodoc
class _$ProductsListGetListCopyWithImpl<$Res>
    implements $ProductsListGetListCopyWith<$Res> {
  _$ProductsListGetListCopyWithImpl(this._self, this._then);

  final ProductsListGetList _self;
  final $Res Function(ProductsListGetList) _then;

/// Create a copy of ProductsListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? listGetState = null,}) {
  return _then(ProductsListGetList(
listGetState: null == listGetState ? _self.listGetState : listGetState // ignore: cast_nullable_to_non_nullable
as ListGetType,
  ));
}


}

/// @nodoc


class ProductsListSelectProduct implements ProductsListEvent {
  const ProductsListSelectProduct({required this.index});
  

 final  int index;

/// Create a copy of ProductsListEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListSelectProductCopyWith<ProductsListSelectProduct> get copyWith => _$ProductsListSelectProductCopyWithImpl<ProductsListSelectProduct>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListSelectProduct&&(identical(other.index, index) || other.index == index));
}


@override
int get hashCode => Object.hash(runtimeType,index);

@override
String toString() {
  return 'ProductsListEvent.selectProduct(index: $index)';
}


}

/// @nodoc
abstract mixin class $ProductsListSelectProductCopyWith<$Res> implements $ProductsListEventCopyWith<$Res> {
  factory $ProductsListSelectProductCopyWith(ProductsListSelectProduct value, $Res Function(ProductsListSelectProduct) _then) = _$ProductsListSelectProductCopyWithImpl;
@useResult
$Res call({
 int index
});




}
/// @nodoc
class _$ProductsListSelectProductCopyWithImpl<$Res>
    implements $ProductsListSelectProductCopyWith<$Res> {
  _$ProductsListSelectProductCopyWithImpl(this._self, this._then);

  final ProductsListSelectProduct _self;
  final $Res Function(ProductsListSelectProduct) _then;

/// Create a copy of ProductsListEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? index = null,}) {
  return _then(ProductsListSelectProduct(
index: null == index ? _self.index : index // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class ProductsListRefresh implements ProductsListEvent {
  const ProductsListRefresh();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListRefresh);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsListEvent.refreshList()';
}


}




// dart format on

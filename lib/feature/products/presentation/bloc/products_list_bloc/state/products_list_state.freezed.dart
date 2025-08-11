// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductsListState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsListState()';
}


}

/// @nodoc
class $ProductsListStateCopyWith<$Res>  {
$ProductsListStateCopyWith(ProductsListState _, $Res Function(ProductsListState) __);
}


/// Adds pattern-matching-related methods to [ProductsListState].
extension ProductsListStatePatterns on ProductsListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductsListInitial value)?  initial,TResult Function( ProductsListLoading value)?  loading,TResult Function( ProductsListLoadingMore value)?  loadingMore,TResult Function( ProductsListSuccess value)?  success,TResult Function( ProductsListFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial(_that);case ProductsListLoading() when loading != null:
return loading(_that);case ProductsListLoadingMore() when loadingMore != null:
return loadingMore(_that);case ProductsListSuccess() when success != null:
return success(_that);case ProductsListFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductsListInitial value)  initial,required TResult Function( ProductsListLoading value)  loading,required TResult Function( ProductsListLoadingMore value)  loadingMore,required TResult Function( ProductsListSuccess value)  success,required TResult Function( ProductsListFailure value)  failure,}){
final _that = this;
switch (_that) {
case ProductsListInitial():
return initial(_that);case ProductsListLoading():
return loading(_that);case ProductsListLoadingMore():
return loadingMore(_that);case ProductsListSuccess():
return success(_that);case ProductsListFailure():
return failure(_that);}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductsListInitial value)?  initial,TResult? Function( ProductsListLoading value)?  loading,TResult? Function( ProductsListLoadingMore value)?  loadingMore,TResult? Function( ProductsListSuccess value)?  success,TResult? Function( ProductsListFailure value)?  failure,}){
final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial(_that);case ProductsListLoading() when loading != null:
return loading(_that);case ProductsListLoadingMore() when loadingMore != null:
return loadingMore(_that);case ProductsListSuccess() when success != null:
return success(_that);case ProductsListFailure() when failure != null:
return failure(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( bool isLoading)?  loading,TResult Function( bool isLoadingMore)?  loadingMore,TResult Function( List<ProductListLocal> products,  ListGetType listGetState,  bool maxReached)?  success,TResult Function( String error)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial();case ProductsListLoading() when loading != null:
return loading(_that.isLoading);case ProductsListLoadingMore() when loadingMore != null:
return loadingMore(_that.isLoadingMore);case ProductsListSuccess() when success != null:
return success(_that.products,_that.listGetState,_that.maxReached);case ProductsListFailure() when failure != null:
return failure(_that.error);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( bool isLoading)  loading,required TResult Function( bool isLoadingMore)  loadingMore,required TResult Function( List<ProductListLocal> products,  ListGetType listGetState,  bool maxReached)  success,required TResult Function( String error)  failure,}) {final _that = this;
switch (_that) {
case ProductsListInitial():
return initial();case ProductsListLoading():
return loading(_that.isLoading);case ProductsListLoadingMore():
return loadingMore(_that.isLoadingMore);case ProductsListSuccess():
return success(_that.products,_that.listGetState,_that.maxReached);case ProductsListFailure():
return failure(_that.error);}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( bool isLoading)?  loading,TResult? Function( bool isLoadingMore)?  loadingMore,TResult? Function( List<ProductListLocal> products,  ListGetType listGetState,  bool maxReached)?  success,TResult? Function( String error)?  failure,}) {final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial();case ProductsListLoading() when loading != null:
return loading(_that.isLoading);case ProductsListLoadingMore() when loadingMore != null:
return loadingMore(_that.isLoadingMore);case ProductsListSuccess() when success != null:
return success(_that.products,_that.listGetState,_that.maxReached);case ProductsListFailure() when failure != null:
return failure(_that.error);case _:
  return null;

}
}

}

/// @nodoc


class ProductsListInitial implements ProductsListState {
  const ProductsListInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'ProductsListState.initial()';
}


}




/// @nodoc


class ProductsListLoading implements ProductsListState {
  const ProductsListLoading({required this.isLoading});
  

 final  bool isLoading;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListLoadingCopyWith<ProductsListLoading> get copyWith => _$ProductsListLoadingCopyWithImpl<ProductsListLoading>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListLoading&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading));
}


@override
int get hashCode => Object.hash(runtimeType,isLoading);

@override
String toString() {
  return 'ProductsListState.loading(isLoading: $isLoading)';
}


}

/// @nodoc
abstract mixin class $ProductsListLoadingCopyWith<$Res> implements $ProductsListStateCopyWith<$Res> {
  factory $ProductsListLoadingCopyWith(ProductsListLoading value, $Res Function(ProductsListLoading) _then) = _$ProductsListLoadingCopyWithImpl;
@useResult
$Res call({
 bool isLoading
});




}
/// @nodoc
class _$ProductsListLoadingCopyWithImpl<$Res>
    implements $ProductsListLoadingCopyWith<$Res> {
  _$ProductsListLoadingCopyWithImpl(this._self, this._then);

  final ProductsListLoading _self;
  final $Res Function(ProductsListLoading) _then;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isLoading = null,}) {
  return _then(ProductsListLoading(
isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProductsListLoadingMore implements ProductsListState {
  const ProductsListLoadingMore({required this.isLoadingMore});
  

 final  bool isLoadingMore;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListLoadingMoreCopyWith<ProductsListLoadingMore> get copyWith => _$ProductsListLoadingMoreCopyWithImpl<ProductsListLoadingMore>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListLoadingMore&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore));
}


@override
int get hashCode => Object.hash(runtimeType,isLoadingMore);

@override
String toString() {
  return 'ProductsListState.loadingMore(isLoadingMore: $isLoadingMore)';
}


}

/// @nodoc
abstract mixin class $ProductsListLoadingMoreCopyWith<$Res> implements $ProductsListStateCopyWith<$Res> {
  factory $ProductsListLoadingMoreCopyWith(ProductsListLoadingMore value, $Res Function(ProductsListLoadingMore) _then) = _$ProductsListLoadingMoreCopyWithImpl;
@useResult
$Res call({
 bool isLoadingMore
});




}
/// @nodoc
class _$ProductsListLoadingMoreCopyWithImpl<$Res>
    implements $ProductsListLoadingMoreCopyWith<$Res> {
  _$ProductsListLoadingMoreCopyWithImpl(this._self, this._then);

  final ProductsListLoadingMore _self;
  final $Res Function(ProductsListLoadingMore) _then;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? isLoadingMore = null,}) {
  return _then(ProductsListLoadingMore(
isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProductsListSuccess implements ProductsListState {
  const ProductsListSuccess({required final  List<ProductListLocal> products, required this.listGetState, required this.maxReached}): _products = products;
  

 final  List<ProductListLocal> _products;
 List<ProductListLocal> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  ListGetType listGetState;
 final  bool maxReached;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListSuccessCopyWith<ProductsListSuccess> get copyWith => _$ProductsListSuccessCopyWithImpl<ProductsListSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListSuccess&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.listGetState, listGetState) || other.listGetState == listGetState)&&(identical(other.maxReached, maxReached) || other.maxReached == maxReached));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),listGetState,maxReached);

@override
String toString() {
  return 'ProductsListState.success(products: $products, listGetState: $listGetState, maxReached: $maxReached)';
}


}

/// @nodoc
abstract mixin class $ProductsListSuccessCopyWith<$Res> implements $ProductsListStateCopyWith<$Res> {
  factory $ProductsListSuccessCopyWith(ProductsListSuccess value, $Res Function(ProductsListSuccess) _then) = _$ProductsListSuccessCopyWithImpl;
@useResult
$Res call({
 List<ProductListLocal> products, ListGetType listGetState, bool maxReached
});




}
/// @nodoc
class _$ProductsListSuccessCopyWithImpl<$Res>
    implements $ProductsListSuccessCopyWith<$Res> {
  _$ProductsListSuccessCopyWithImpl(this._self, this._then);

  final ProductsListSuccess _self;
  final $Res Function(ProductsListSuccess) _then;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? products = null,Object? listGetState = null,Object? maxReached = null,}) {
  return _then(ProductsListSuccess(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductListLocal>,listGetState: null == listGetState ? _self.listGetState : listGetState // ignore: cast_nullable_to_non_nullable
as ListGetType,maxReached: null == maxReached ? _self.maxReached : maxReached // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class ProductsListFailure implements ProductsListState {
  const ProductsListFailure({required this.error});
  

 final  String error;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListFailureCopyWith<ProductsListFailure> get copyWith => _$ProductsListFailureCopyWithImpl<ProductsListFailure>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListFailure&&(identical(other.error, error) || other.error == error));
}


@override
int get hashCode => Object.hash(runtimeType,error);

@override
String toString() {
  return 'ProductsListState.failure(error: $error)';
}


}

/// @nodoc
abstract mixin class $ProductsListFailureCopyWith<$Res> implements $ProductsListStateCopyWith<$Res> {
  factory $ProductsListFailureCopyWith(ProductsListFailure value, $Res Function(ProductsListFailure) _then) = _$ProductsListFailureCopyWithImpl;
@useResult
$Res call({
 String error
});




}
/// @nodoc
class _$ProductsListFailureCopyWithImpl<$Res>
    implements $ProductsListFailureCopyWith<$Res> {
  _$ProductsListFailureCopyWithImpl(this._self, this._then);

  final ProductsListFailure _self;
  final $Res Function(ProductsListFailure) _then;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? error = null,}) {
  return _then(ProductsListFailure(
error: null == error ? _self.error : error // ignore: cast_nullable_to_non_nullable
as String,
  ));
}


}

// dart format on

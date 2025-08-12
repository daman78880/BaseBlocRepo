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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( ProductsListInitial value)?  initial,TResult Function( ProductsListSuccess value)?  success,TResult Function( ProductsListFailure value)?  failure,required TResult orElse(),}){
final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial(_that);case ProductsListSuccess() when success != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( ProductsListInitial value)  initial,required TResult Function( ProductsListSuccess value)  success,required TResult Function( ProductsListFailure value)  failure,}){
final _that = this;
switch (_that) {
case ProductsListInitial():
return initial(_that);case ProductsListSuccess():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( ProductsListInitial value)?  initial,TResult? Function( ProductsListSuccess value)?  success,TResult? Function( ProductsListFailure value)?  failure,}){
final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial(_that);case ProductsListSuccess() when success != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function( List<ProductListLocal> products,  ListGetType listGetState,  LoadingStatus status,  int currentPage,  bool hasReachedMax,  String? paginationErrorMsg)?  success,TResult Function( String error)?  failure,required TResult orElse(),}) {final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial();case ProductsListSuccess() when success != null:
return success(_that.products,_that.listGetState,_that.status,_that.currentPage,_that.hasReachedMax,_that.paginationErrorMsg);case ProductsListFailure() when failure != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function( List<ProductListLocal> products,  ListGetType listGetState,  LoadingStatus status,  int currentPage,  bool hasReachedMax,  String? paginationErrorMsg)  success,required TResult Function( String error)  failure,}) {final _that = this;
switch (_that) {
case ProductsListInitial():
return initial();case ProductsListSuccess():
return success(_that.products,_that.listGetState,_that.status,_that.currentPage,_that.hasReachedMax,_that.paginationErrorMsg);case ProductsListFailure():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function( List<ProductListLocal> products,  ListGetType listGetState,  LoadingStatus status,  int currentPage,  bool hasReachedMax,  String? paginationErrorMsg)?  success,TResult? Function( String error)?  failure,}) {final _that = this;
switch (_that) {
case ProductsListInitial() when initial != null:
return initial();case ProductsListSuccess() when success != null:
return success(_that.products,_that.listGetState,_that.status,_that.currentPage,_that.hasReachedMax,_that.paginationErrorMsg);case ProductsListFailure() when failure != null:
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


class ProductsListSuccess implements ProductsListState {
  const ProductsListSuccess({required final  List<ProductListLocal> products, required this.listGetState, required this.status, required this.currentPage, required this.hasReachedMax, this.paginationErrorMsg}): _products = products;
  

 final  List<ProductListLocal> _products;
 List<ProductListLocal> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  ListGetType listGetState;
 final  LoadingStatus status;
 final  int currentPage;
 final  bool hasReachedMax;
 final  String? paginationErrorMsg;

/// Create a copy of ProductsListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductsListSuccessCopyWith<ProductsListSuccess> get copyWith => _$ProductsListSuccessCopyWithImpl<ProductsListSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductsListSuccess&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.listGetState, listGetState) || other.listGetState == listGetState)&&(identical(other.status, status) || other.status == status)&&(identical(other.currentPage, currentPage) || other.currentPage == currentPage)&&(identical(other.hasReachedMax, hasReachedMax) || other.hasReachedMax == hasReachedMax)&&(identical(other.paginationErrorMsg, paginationErrorMsg) || other.paginationErrorMsg == paginationErrorMsg));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),listGetState,status,currentPage,hasReachedMax,paginationErrorMsg);

@override
String toString() {
  return 'ProductsListState.success(products: $products, listGetState: $listGetState, status: $status, currentPage: $currentPage, hasReachedMax: $hasReachedMax, paginationErrorMsg: $paginationErrorMsg)';
}


}

/// @nodoc
abstract mixin class $ProductsListSuccessCopyWith<$Res> implements $ProductsListStateCopyWith<$Res> {
  factory $ProductsListSuccessCopyWith(ProductsListSuccess value, $Res Function(ProductsListSuccess) _then) = _$ProductsListSuccessCopyWithImpl;
@useResult
$Res call({
 List<ProductListLocal> products, ListGetType listGetState, LoadingStatus status, int currentPage, bool hasReachedMax, String? paginationErrorMsg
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
@pragma('vm:prefer-inline') $Res call({Object? products = null,Object? listGetState = null,Object? status = null,Object? currentPage = null,Object? hasReachedMax = null,Object? paginationErrorMsg = freezed,}) {
  return _then(ProductsListSuccess(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductListLocal>,listGetState: null == listGetState ? _self.listGetState : listGetState // ignore: cast_nullable_to_non_nullable
as ListGetType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as LoadingStatus,currentPage: null == currentPage ? _self.currentPage : currentPage // ignore: cast_nullable_to_non_nullable
as int,hasReachedMax: null == hasReachedMax ? _self.hasReachedMax : hasReachedMax // ignore: cast_nullable_to_non_nullable
as bool,paginationErrorMsg: freezed == paginationErrorMsg ? _self.paginationErrorMsg : paginationErrorMsg // ignore: cast_nullable_to_non_nullable
as String?,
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

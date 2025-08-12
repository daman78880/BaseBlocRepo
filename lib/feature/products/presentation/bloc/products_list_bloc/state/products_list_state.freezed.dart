// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'products_list_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductsListState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)
        success,
    required TResult Function(String error) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult? Function(String error)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductsListInitial value) initial,
    required TResult Function(ProductsListSuccess value) success,
    required TResult Function(ProductsListFailure value) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductsListInitial value)? initial,
    TResult? Function(ProductsListSuccess value)? success,
    TResult? Function(ProductsListFailure value)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductsListInitial value)? initial,
    TResult Function(ProductsListSuccess value)? success,
    TResult Function(ProductsListFailure value)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductsListStateCopyWith<$Res> {
  factory $ProductsListStateCopyWith(
          ProductsListState value, $Res Function(ProductsListState) then) =
      _$ProductsListStateCopyWithImpl<$Res, ProductsListState>;
}

/// @nodoc
class _$ProductsListStateCopyWithImpl<$Res, $Val extends ProductsListState>
    implements $ProductsListStateCopyWith<$Res> {
  _$ProductsListStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ProductsListInitialImplCopyWith<$Res> {
  factory _$$ProductsListInitialImplCopyWith(_$ProductsListInitialImpl value,
          $Res Function(_$ProductsListInitialImpl) then) =
      __$$ProductsListInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ProductsListInitialImplCopyWithImpl<$Res>
    extends _$ProductsListStateCopyWithImpl<$Res, _$ProductsListInitialImpl>
    implements _$$ProductsListInitialImplCopyWith<$Res> {
  __$$ProductsListInitialImplCopyWithImpl(_$ProductsListInitialImpl _value,
      $Res Function(_$ProductsListInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ProductsListInitialImpl implements ProductsListInitial {
  const _$ProductsListInitialImpl();

  @override
  String toString() {
    return 'ProductsListState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductsListInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)
        success,
    required TResult Function(String error) failure,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult? Function(String error)? failure,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial();
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductsListInitial value) initial,
    required TResult Function(ProductsListSuccess value) success,
    required TResult Function(ProductsListFailure value) failure,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductsListInitial value)? initial,
    TResult? Function(ProductsListSuccess value)? success,
    TResult? Function(ProductsListFailure value)? failure,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductsListInitial value)? initial,
    TResult Function(ProductsListSuccess value)? success,
    TResult Function(ProductsListFailure value)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ProductsListInitial implements ProductsListState {
  const factory ProductsListInitial() = _$ProductsListInitialImpl;
}

/// @nodoc
abstract class _$$ProductsListSuccessImplCopyWith<$Res> {
  factory _$$ProductsListSuccessImplCopyWith(_$ProductsListSuccessImpl value,
          $Res Function(_$ProductsListSuccessImpl) then) =
      __$$ProductsListSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call(
      {List<ProductListLocal> products,
      ListGetType listGetState,
      LoadingStatus status,
      int currentPage,
      bool hasReachedMax,
      String? paginationErrorMsg});
}

/// @nodoc
class __$$ProductsListSuccessImplCopyWithImpl<$Res>
    extends _$ProductsListStateCopyWithImpl<$Res, _$ProductsListSuccessImpl>
    implements _$$ProductsListSuccessImplCopyWith<$Res> {
  __$$ProductsListSuccessImplCopyWithImpl(_$ProductsListSuccessImpl _value,
      $Res Function(_$ProductsListSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? products = null,
    Object? listGetState = null,
    Object? status = null,
    Object? currentPage = null,
    Object? hasReachedMax = null,
    Object? paginationErrorMsg = freezed,
  }) {
    return _then(_$ProductsListSuccessImpl(
      products: null == products
          ? _value._products
          : products // ignore: cast_nullable_to_non_nullable
              as List<ProductListLocal>,
      listGetState: null == listGetState
          ? _value.listGetState
          : listGetState // ignore: cast_nullable_to_non_nullable
              as ListGetType,
      status: null == status
          ? _value.status
          : status // ignore: cast_nullable_to_non_nullable
              as LoadingStatus,
      currentPage: null == currentPage
          ? _value.currentPage
          : currentPage // ignore: cast_nullable_to_non_nullable
              as int,
      hasReachedMax: null == hasReachedMax
          ? _value.hasReachedMax
          : hasReachedMax // ignore: cast_nullable_to_non_nullable
              as bool,
      paginationErrorMsg: freezed == paginationErrorMsg
          ? _value.paginationErrorMsg
          : paginationErrorMsg // ignore: cast_nullable_to_non_nullable
              as String?,
    ));
  }
}

/// @nodoc

class _$ProductsListSuccessImpl implements ProductsListSuccess {
  const _$ProductsListSuccessImpl(
      {required final List<ProductListLocal> products,
      required this.listGetState,
      required this.status,
      required this.currentPage,
      required this.hasReachedMax,
      this.paginationErrorMsg})
      : _products = products;

  final List<ProductListLocal> _products;
  @override
  List<ProductListLocal> get products {
    if (_products is EqualUnmodifiableListView) return _products;
    // ignore: implicit_dynamic_type
    return EqualUnmodifiableListView(_products);
  }

  @override
  final ListGetType listGetState;
  @override
  final LoadingStatus status;
  @override
  final int currentPage;
  @override
  final bool hasReachedMax;
  @override
  final String? paginationErrorMsg;

  @override
  String toString() {
    return 'ProductsListState.success(products: $products, listGetState: $listGetState, status: $status, currentPage: $currentPage, hasReachedMax: $hasReachedMax, paginationErrorMsg: $paginationErrorMsg)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductsListSuccessImpl &&
            const DeepCollectionEquality().equals(other._products, _products) &&
            (identical(other.listGetState, listGetState) ||
                other.listGetState == listGetState) &&
            (identical(other.status, status) || other.status == status) &&
            (identical(other.currentPage, currentPage) ||
                other.currentPage == currentPage) &&
            (identical(other.hasReachedMax, hasReachedMax) ||
                other.hasReachedMax == hasReachedMax) &&
            (identical(other.paginationErrorMsg, paginationErrorMsg) ||
                other.paginationErrorMsg == paginationErrorMsg));
  }

  @override
  int get hashCode => Object.hash(
      runtimeType,
      const DeepCollectionEquality().hash(_products),
      listGetState,
      status,
      currentPage,
      hasReachedMax,
      paginationErrorMsg);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductsListSuccessImplCopyWith<_$ProductsListSuccessImpl> get copyWith =>
      __$$ProductsListSuccessImplCopyWithImpl<_$ProductsListSuccessImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)
        success,
    required TResult Function(String error) failure,
  }) {
    return success(products, listGetState, status, currentPage, hasReachedMax,
        paginationErrorMsg);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult? Function(String error)? failure,
  }) {
    return success?.call(products, listGetState, status, currentPage,
        hasReachedMax, paginationErrorMsg);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(products, listGetState, status, currentPage, hasReachedMax,
          paginationErrorMsg);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductsListInitial value) initial,
    required TResult Function(ProductsListSuccess value) success,
    required TResult Function(ProductsListFailure value) failure,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductsListInitial value)? initial,
    TResult? Function(ProductsListSuccess value)? success,
    TResult? Function(ProductsListFailure value)? failure,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductsListInitial value)? initial,
    TResult Function(ProductsListSuccess value)? success,
    TResult Function(ProductsListFailure value)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class ProductsListSuccess implements ProductsListState {
  const factory ProductsListSuccess(
      {required final List<ProductListLocal> products,
      required final ListGetType listGetState,
      required final LoadingStatus status,
      required final int currentPage,
      required final bool hasReachedMax,
      final String? paginationErrorMsg}) = _$ProductsListSuccessImpl;

  List<ProductListLocal> get products;
  ListGetType get listGetState;
  LoadingStatus get status;
  int get currentPage;
  bool get hasReachedMax;
  String? get paginationErrorMsg;
  @JsonKey(ignore: true)
  _$$ProductsListSuccessImplCopyWith<_$ProductsListSuccessImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProductsListFailureImplCopyWith<$Res> {
  factory _$$ProductsListFailureImplCopyWith(_$ProductsListFailureImpl value,
          $Res Function(_$ProductsListFailureImpl) then) =
      __$$ProductsListFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$$ProductsListFailureImplCopyWithImpl<$Res>
    extends _$ProductsListStateCopyWithImpl<$Res, _$ProductsListFailureImpl>
    implements _$$ProductsListFailureImplCopyWith<$Res> {
  __$$ProductsListFailureImplCopyWithImpl(_$ProductsListFailureImpl _value,
      $Res Function(_$ProductsListFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
  }) {
    return _then(_$ProductsListFailureImpl(
      error: null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ProductsListFailureImpl implements ProductsListFailure {
  const _$ProductsListFailureImpl({required this.error});

  @override
  final String error;

  @override
  String toString() {
    return 'ProductsListState.failure(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductsListFailureImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductsListFailureImplCopyWith<_$ProductsListFailureImpl> get copyWith =>
      __$$ProductsListFailureImplCopyWithImpl<_$ProductsListFailureImpl>(
          this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)
        success,
    required TResult Function(String error) failure,
  }) {
    return failure(error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult? Function(String error)? failure,
  }) {
    return failure?.call(error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(
            List<ProductListLocal> products,
            ListGetType listGetState,
            LoadingStatus status,
            int currentPage,
            bool hasReachedMax,
            String? paginationErrorMsg)?
        success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(error);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductsListInitial value) initial,
    required TResult Function(ProductsListSuccess value) success,
    required TResult Function(ProductsListFailure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductsListInitial value)? initial,
    TResult? Function(ProductsListSuccess value)? success,
    TResult? Function(ProductsListFailure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductsListInitial value)? initial,
    TResult Function(ProductsListSuccess value)? success,
    TResult Function(ProductsListFailure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class ProductsListFailure implements ProductsListState {
  const factory ProductsListFailure({required final String error}) =
      _$ProductsListFailureImpl;

  String get error;
  @JsonKey(ignore: true)
  _$$ProductsListFailureImplCopyWith<_$ProductsListFailureImpl> get copyWith =>
      throw _privateConstructorUsedError;
}

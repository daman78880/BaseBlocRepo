// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_detail_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

/// @nodoc
mixin _$ProductDetailState {
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(bool isLoading) loading,
    required TResult Function(ProductListLocal product) success,
    required TResult Function(String error) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(bool isLoading)? loading,
    TResult? Function(ProductListLocal product)? success,
    TResult? Function(String error)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(bool isLoading)? loading,
    TResult Function(ProductListLocal product)? success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductDetailInitial value) initial,
    required TResult Function(ProductDetailLoading value) loading,
    required TResult Function(ProductDetailSuccess value) success,
    required TResult Function(ProductDetailFailure value) failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductDetailInitial value)? initial,
    TResult? Function(ProductDetailLoading value)? loading,
    TResult? Function(ProductDetailSuccess value)? success,
    TResult? Function(ProductDetailFailure value)? failure,
  }) =>
      throw _privateConstructorUsedError;
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductDetailInitial value)? initial,
    TResult Function(ProductDetailLoading value)? loading,
    TResult Function(ProductDetailSuccess value)? success,
    TResult Function(ProductDetailFailure value)? failure,
    required TResult orElse(),
  }) =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $ProductDetailStateCopyWith<$Res> {
  factory $ProductDetailStateCopyWith(
          ProductDetailState value, $Res Function(ProductDetailState) then) =
      _$ProductDetailStateCopyWithImpl<$Res, ProductDetailState>;
}

/// @nodoc
class _$ProductDetailStateCopyWithImpl<$Res, $Val extends ProductDetailState>
    implements $ProductDetailStateCopyWith<$Res> {
  _$ProductDetailStateCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;
}

/// @nodoc
abstract class _$$ProductDetailInitialImplCopyWith<$Res> {
  factory _$$ProductDetailInitialImplCopyWith(_$ProductDetailInitialImpl value,
          $Res Function(_$ProductDetailInitialImpl) then) =
      __$$ProductDetailInitialImplCopyWithImpl<$Res>;
}

/// @nodoc
class __$$ProductDetailInitialImplCopyWithImpl<$Res>
    extends _$ProductDetailStateCopyWithImpl<$Res, _$ProductDetailInitialImpl>
    implements _$$ProductDetailInitialImplCopyWith<$Res> {
  __$$ProductDetailInitialImplCopyWithImpl(_$ProductDetailInitialImpl _value,
      $Res Function(_$ProductDetailInitialImpl) _then)
      : super(_value, _then);
}

/// @nodoc

class _$ProductDetailInitialImpl implements ProductDetailInitial {
  const _$ProductDetailInitialImpl();

  @override
  String toString() {
    return 'ProductDetailState.initial()';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailInitialImpl);
  }

  @override
  int get hashCode => runtimeType.hashCode;

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(bool isLoading) loading,
    required TResult Function(ProductListLocal product) success,
    required TResult Function(String error) failure,
  }) {
    return initial();
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(bool isLoading)? loading,
    TResult? Function(ProductListLocal product)? success,
    TResult? Function(String error)? failure,
  }) {
    return initial?.call();
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(bool isLoading)? loading,
    TResult Function(ProductListLocal product)? success,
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
    required TResult Function(ProductDetailInitial value) initial,
    required TResult Function(ProductDetailLoading value) loading,
    required TResult Function(ProductDetailSuccess value) success,
    required TResult Function(ProductDetailFailure value) failure,
  }) {
    return initial(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductDetailInitial value)? initial,
    TResult? Function(ProductDetailLoading value)? loading,
    TResult? Function(ProductDetailSuccess value)? success,
    TResult? Function(ProductDetailFailure value)? failure,
  }) {
    return initial?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductDetailInitial value)? initial,
    TResult Function(ProductDetailLoading value)? loading,
    TResult Function(ProductDetailSuccess value)? success,
    TResult Function(ProductDetailFailure value)? failure,
    required TResult orElse(),
  }) {
    if (initial != null) {
      return initial(this);
    }
    return orElse();
  }
}

abstract class ProductDetailInitial implements ProductDetailState {
  const factory ProductDetailInitial() = _$ProductDetailInitialImpl;
}

/// @nodoc
abstract class _$$ProductDetailLoadingImplCopyWith<$Res> {
  factory _$$ProductDetailLoadingImplCopyWith(_$ProductDetailLoadingImpl value,
          $Res Function(_$ProductDetailLoadingImpl) then) =
      __$$ProductDetailLoadingImplCopyWithImpl<$Res>;
  @useResult
  $Res call({bool isLoading});
}

/// @nodoc
class __$$ProductDetailLoadingImplCopyWithImpl<$Res>
    extends _$ProductDetailStateCopyWithImpl<$Res, _$ProductDetailLoadingImpl>
    implements _$$ProductDetailLoadingImplCopyWith<$Res> {
  __$$ProductDetailLoadingImplCopyWithImpl(_$ProductDetailLoadingImpl _value,
      $Res Function(_$ProductDetailLoadingImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? isLoading = null,
  }) {
    return _then(_$ProductDetailLoadingImpl(
      isLoading: null == isLoading
          ? _value.isLoading
          : isLoading // ignore: cast_nullable_to_non_nullable
              as bool,
    ));
  }
}

/// @nodoc

class _$ProductDetailLoadingImpl implements ProductDetailLoading {
  const _$ProductDetailLoadingImpl({required this.isLoading});

  @override
  final bool isLoading;

  @override
  String toString() {
    return 'ProductDetailState.loading(isLoading: $isLoading)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailLoadingImpl &&
            (identical(other.isLoading, isLoading) ||
                other.isLoading == isLoading));
  }

  @override
  int get hashCode => Object.hash(runtimeType, isLoading);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductDetailLoadingImplCopyWith<_$ProductDetailLoadingImpl>
      get copyWith =>
          __$$ProductDetailLoadingImplCopyWithImpl<_$ProductDetailLoadingImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(bool isLoading) loading,
    required TResult Function(ProductListLocal product) success,
    required TResult Function(String error) failure,
  }) {
    return loading(isLoading);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(bool isLoading)? loading,
    TResult? Function(ProductListLocal product)? success,
    TResult? Function(String error)? failure,
  }) {
    return loading?.call(isLoading);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(bool isLoading)? loading,
    TResult Function(ProductListLocal product)? success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(isLoading);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductDetailInitial value) initial,
    required TResult Function(ProductDetailLoading value) loading,
    required TResult Function(ProductDetailSuccess value) success,
    required TResult Function(ProductDetailFailure value) failure,
  }) {
    return loading(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductDetailInitial value)? initial,
    TResult? Function(ProductDetailLoading value)? loading,
    TResult? Function(ProductDetailSuccess value)? success,
    TResult? Function(ProductDetailFailure value)? failure,
  }) {
    return loading?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductDetailInitial value)? initial,
    TResult Function(ProductDetailLoading value)? loading,
    TResult Function(ProductDetailSuccess value)? success,
    TResult Function(ProductDetailFailure value)? failure,
    required TResult orElse(),
  }) {
    if (loading != null) {
      return loading(this);
    }
    return orElse();
  }
}

abstract class ProductDetailLoading implements ProductDetailState {
  const factory ProductDetailLoading({required final bool isLoading}) =
      _$ProductDetailLoadingImpl;

  bool get isLoading;
  @JsonKey(ignore: true)
  _$$ProductDetailLoadingImplCopyWith<_$ProductDetailLoadingImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProductDetailSuccessImplCopyWith<$Res> {
  factory _$$ProductDetailSuccessImplCopyWith(_$ProductDetailSuccessImpl value,
          $Res Function(_$ProductDetailSuccessImpl) then) =
      __$$ProductDetailSuccessImplCopyWithImpl<$Res>;
  @useResult
  $Res call({ProductListLocal product});
}

/// @nodoc
class __$$ProductDetailSuccessImplCopyWithImpl<$Res>
    extends _$ProductDetailStateCopyWithImpl<$Res, _$ProductDetailSuccessImpl>
    implements _$$ProductDetailSuccessImplCopyWith<$Res> {
  __$$ProductDetailSuccessImplCopyWithImpl(_$ProductDetailSuccessImpl _value,
      $Res Function(_$ProductDetailSuccessImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? product = null,
  }) {
    return _then(_$ProductDetailSuccessImpl(
      product: null == product
          ? _value.product
          : product // ignore: cast_nullable_to_non_nullable
              as ProductListLocal,
    ));
  }
}

/// @nodoc

class _$ProductDetailSuccessImpl implements ProductDetailSuccess {
  const _$ProductDetailSuccessImpl({required this.product});

  @override
  final ProductListLocal product;

  @override
  String toString() {
    return 'ProductDetailState.success(product: $product)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailSuccessImpl &&
            (identical(other.product, product) || other.product == product));
  }

  @override
  int get hashCode => Object.hash(runtimeType, product);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductDetailSuccessImplCopyWith<_$ProductDetailSuccessImpl>
      get copyWith =>
          __$$ProductDetailSuccessImplCopyWithImpl<_$ProductDetailSuccessImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(bool isLoading) loading,
    required TResult Function(ProductListLocal product) success,
    required TResult Function(String error) failure,
  }) {
    return success(product);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(bool isLoading)? loading,
    TResult? Function(ProductListLocal product)? success,
    TResult? Function(String error)? failure,
  }) {
    return success?.call(product);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(bool isLoading)? loading,
    TResult Function(ProductListLocal product)? success,
    TResult Function(String error)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(product);
    }
    return orElse();
  }

  @override
  @optionalTypeArgs
  TResult map<TResult extends Object?>({
    required TResult Function(ProductDetailInitial value) initial,
    required TResult Function(ProductDetailLoading value) loading,
    required TResult Function(ProductDetailSuccess value) success,
    required TResult Function(ProductDetailFailure value) failure,
  }) {
    return success(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductDetailInitial value)? initial,
    TResult? Function(ProductDetailLoading value)? loading,
    TResult? Function(ProductDetailSuccess value)? success,
    TResult? Function(ProductDetailFailure value)? failure,
  }) {
    return success?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductDetailInitial value)? initial,
    TResult Function(ProductDetailLoading value)? loading,
    TResult Function(ProductDetailSuccess value)? success,
    TResult Function(ProductDetailFailure value)? failure,
    required TResult orElse(),
  }) {
    if (success != null) {
      return success(this);
    }
    return orElse();
  }
}

abstract class ProductDetailSuccess implements ProductDetailState {
  const factory ProductDetailSuccess(
      {required final ProductListLocal product}) = _$ProductDetailSuccessImpl;

  ProductListLocal get product;
  @JsonKey(ignore: true)
  _$$ProductDetailSuccessImplCopyWith<_$ProductDetailSuccessImpl>
      get copyWith => throw _privateConstructorUsedError;
}

/// @nodoc
abstract class _$$ProductDetailFailureImplCopyWith<$Res> {
  factory _$$ProductDetailFailureImplCopyWith(_$ProductDetailFailureImpl value,
          $Res Function(_$ProductDetailFailureImpl) then) =
      __$$ProductDetailFailureImplCopyWithImpl<$Res>;
  @useResult
  $Res call({String error});
}

/// @nodoc
class __$$ProductDetailFailureImplCopyWithImpl<$Res>
    extends _$ProductDetailStateCopyWithImpl<$Res, _$ProductDetailFailureImpl>
    implements _$$ProductDetailFailureImplCopyWith<$Res> {
  __$$ProductDetailFailureImplCopyWithImpl(_$ProductDetailFailureImpl _value,
      $Res Function(_$ProductDetailFailureImpl) _then)
      : super(_value, _then);

  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? error = null,
  }) {
    return _then(_$ProductDetailFailureImpl(
      error: null == error
          ? _value.error
          : error // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc

class _$ProductDetailFailureImpl implements ProductDetailFailure {
  const _$ProductDetailFailureImpl({required this.error});

  @override
  final String error;

  @override
  String toString() {
    return 'ProductDetailState.failure(error: $error)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$ProductDetailFailureImpl &&
            (identical(other.error, error) || other.error == error));
  }

  @override
  int get hashCode => Object.hash(runtimeType, error);

  @JsonKey(ignore: true)
  @override
  @pragma('vm:prefer-inline')
  _$$ProductDetailFailureImplCopyWith<_$ProductDetailFailureImpl>
      get copyWith =>
          __$$ProductDetailFailureImplCopyWithImpl<_$ProductDetailFailureImpl>(
              this, _$identity);

  @override
  @optionalTypeArgs
  TResult when<TResult extends Object?>({
    required TResult Function() initial,
    required TResult Function(bool isLoading) loading,
    required TResult Function(ProductListLocal product) success,
    required TResult Function(String error) failure,
  }) {
    return failure(error);
  }

  @override
  @optionalTypeArgs
  TResult? whenOrNull<TResult extends Object?>({
    TResult? Function()? initial,
    TResult? Function(bool isLoading)? loading,
    TResult? Function(ProductListLocal product)? success,
    TResult? Function(String error)? failure,
  }) {
    return failure?.call(error);
  }

  @override
  @optionalTypeArgs
  TResult maybeWhen<TResult extends Object?>({
    TResult Function()? initial,
    TResult Function(bool isLoading)? loading,
    TResult Function(ProductListLocal product)? success,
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
    required TResult Function(ProductDetailInitial value) initial,
    required TResult Function(ProductDetailLoading value) loading,
    required TResult Function(ProductDetailSuccess value) success,
    required TResult Function(ProductDetailFailure value) failure,
  }) {
    return failure(this);
  }

  @override
  @optionalTypeArgs
  TResult? mapOrNull<TResult extends Object?>({
    TResult? Function(ProductDetailInitial value)? initial,
    TResult? Function(ProductDetailLoading value)? loading,
    TResult? Function(ProductDetailSuccess value)? success,
    TResult? Function(ProductDetailFailure value)? failure,
  }) {
    return failure?.call(this);
  }

  @override
  @optionalTypeArgs
  TResult maybeMap<TResult extends Object?>({
    TResult Function(ProductDetailInitial value)? initial,
    TResult Function(ProductDetailLoading value)? loading,
    TResult Function(ProductDetailSuccess value)? success,
    TResult Function(ProductDetailFailure value)? failure,
    required TResult orElse(),
  }) {
    if (failure != null) {
      return failure(this);
    }
    return orElse();
  }
}

abstract class ProductDetailFailure implements ProductDetailState {
  const factory ProductDetailFailure({required final String error}) =
      _$ProductDetailFailureImpl;

  String get error;
  @JsonKey(ignore: true)
  _$$ProductDetailFailureImplCopyWith<_$ProductDetailFailureImpl>
      get copyWith => throw _privateConstructorUsedError;
}

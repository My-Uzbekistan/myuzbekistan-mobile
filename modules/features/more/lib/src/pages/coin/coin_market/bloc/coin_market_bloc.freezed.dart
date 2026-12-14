// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_market_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinMarketEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinMarketEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinMarketEvent()';
}


}

/// @nodoc
class $CoinMarketEventCopyWith<$Res>  {
$CoinMarketEventCopyWith(CoinMarketEvent _, $Res Function(CoinMarketEvent) __);
}


/// Adds pattern-matching-related methods to [CoinMarketEvent].
extension CoinMarketEventPatterns on CoinMarketEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinMarketLoad value)?  load,TResult Function( _CoinMarketLoadMore value)?  loadMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load(_that);case _CoinMarketLoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinMarketLoad value)  load,required TResult Function( _CoinMarketLoadMore value)  loadMore,}){
final _that = this;
switch (_that) {
case _CoinMarketLoad():
return load(_that);case _CoinMarketLoadMore():
return loadMore(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinMarketLoad value)?  load,TResult? Function( _CoinMarketLoadMore value)?  loadMore,}){
final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load(_that);case _CoinMarketLoadMore() when loadMore != null:
return loadMore(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function()?  loadMore,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load();case _CoinMarketLoadMore() when loadMore != null:
return loadMore();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function()  loadMore,}) {final _that = this;
switch (_that) {
case _CoinMarketLoad():
return load();case _CoinMarketLoadMore():
return loadMore();case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function()?  loadMore,}) {final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load();case _CoinMarketLoadMore() when loadMore != null:
return loadMore();case _:
  return null;

}
}

}

/// @nodoc


class _CoinMarketLoad implements CoinMarketEvent {
   _CoinMarketLoad();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinMarketLoad);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinMarketEvent.load()';
}


}




/// @nodoc


class _CoinMarketLoadMore implements CoinMarketEvent {
   _CoinMarketLoadMore();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinMarketLoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinMarketEvent.loadMore()';
}


}




/// @nodoc
mixin _$CoinMarketState {

 List<CoinProduct> get products; List<CoinPartner> get partners; int get page; bool get hasMore; bool get isLoading; bool get isLoadingMore; bool get loadFailed; String? get errorMessage;
/// Create a copy of CoinMarketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinMarketStateCopyWith<CoinMarketState> get copyWith => _$CoinMarketStateCopyWithImpl<CoinMarketState>(this as CoinMarketState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinMarketState&&const DeepCollectionEquality().equals(other.products, products)&&const DeepCollectionEquality().equals(other.partners, partners)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(products),const DeepCollectionEquality().hash(partners),page,hasMore,isLoading,isLoadingMore,loadFailed,errorMessage);

@override
String toString() {
  return 'CoinMarketState(products: $products, partners: $partners, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, loadFailed: $loadFailed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinMarketStateCopyWith<$Res>  {
  factory $CoinMarketStateCopyWith(CoinMarketState value, $Res Function(CoinMarketState) _then) = _$CoinMarketStateCopyWithImpl;
@useResult
$Res call({
 List<CoinProduct> products, List<CoinPartner> partners, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool loadFailed, String? errorMessage
});




}
/// @nodoc
class _$CoinMarketStateCopyWithImpl<$Res>
    implements $CoinMarketStateCopyWith<$Res> {
  _$CoinMarketStateCopyWithImpl(this._self, this._then);

  final CoinMarketState _self;
  final $Res Function(CoinMarketState) _then;

/// Create a copy of CoinMarketState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? partners = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? loadFailed = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<CoinProduct>,partners: null == partners ? _self.partners : partners // ignore: cast_nullable_to_non_nullable
as List<CoinPartner>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinMarketState].
extension CoinMarketStatePatterns on CoinMarketState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinMarketState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinMarketState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinMarketState value)  $default,){
final _that = this;
switch (_that) {
case _CoinMarketState():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinMarketState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinMarketState() when $default != null:
return $default(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoinProduct> products,  List<CoinPartner> partners,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinMarketState() when $default != null:
return $default(_that.products,_that.partners,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoinProduct> products,  List<CoinPartner> partners,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinMarketState():
return $default(_that.products,_that.partners,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
  throw StateError('Unexpected subclass');

}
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoinProduct> products,  List<CoinPartner> partners,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinMarketState() when $default != null:
return $default(_that.products,_that.partners,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinMarketState implements CoinMarketState {
  const _CoinMarketState({final  List<CoinProduct> products = const [], final  List<CoinPartner> partners = const [], this.page = 1, this.hasMore = false, this.isLoading = false, this.isLoadingMore = false, this.loadFailed = false, this.errorMessage}): _products = products,_partners = partners;
  

 final  List<CoinProduct> _products;
@override@JsonKey() List<CoinProduct> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

 final  List<CoinPartner> _partners;
@override@JsonKey() List<CoinPartner> get partners {
  if (_partners is EqualUnmodifiableListView) return _partners;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_partners);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool loadFailed;
@override final  String? errorMessage;

/// Create a copy of CoinMarketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinMarketStateCopyWith<_CoinMarketState> get copyWith => __$CoinMarketStateCopyWithImpl<_CoinMarketState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinMarketState&&const DeepCollectionEquality().equals(other._products, _products)&&const DeepCollectionEquality().equals(other._partners, _partners)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),const DeepCollectionEquality().hash(_partners),page,hasMore,isLoading,isLoadingMore,loadFailed,errorMessage);

@override
String toString() {
  return 'CoinMarketState(products: $products, partners: $partners, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, loadFailed: $loadFailed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinMarketStateCopyWith<$Res> implements $CoinMarketStateCopyWith<$Res> {
  factory _$CoinMarketStateCopyWith(_CoinMarketState value, $Res Function(_CoinMarketState) _then) = __$CoinMarketStateCopyWithImpl;
@override @useResult
$Res call({
 List<CoinProduct> products, List<CoinPartner> partners, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool loadFailed, String? errorMessage
});




}
/// @nodoc
class __$CoinMarketStateCopyWithImpl<$Res>
    implements _$CoinMarketStateCopyWith<$Res> {
  __$CoinMarketStateCopyWithImpl(this._self, this._then);

  final _CoinMarketState _self;
  final $Res Function(_CoinMarketState) _then;

/// Create a copy of CoinMarketState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? partners = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? loadFailed = null,Object? errorMessage = freezed,}) {
  return _then(_CoinMarketState(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<CoinProduct>,partners: null == partners ? _self._partners : partners // ignore: cast_nullable_to_non_nullable
as List<CoinPartner>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

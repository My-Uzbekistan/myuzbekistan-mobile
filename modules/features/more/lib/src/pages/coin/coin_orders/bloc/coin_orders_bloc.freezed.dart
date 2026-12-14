// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_orders_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinOrdersEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinOrdersEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinOrdersEvent()';
}


}

/// @nodoc
class $CoinOrdersEventCopyWith<$Res>  {
$CoinOrdersEventCopyWith(CoinOrdersEvent _, $Res Function(CoinOrdersEvent) __);
}


/// Adds pattern-matching-related methods to [CoinOrdersEvent].
extension CoinOrdersEventPatterns on CoinOrdersEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinOrdersLoad value)?  load,TResult Function( _CoinOrdersLoadMore value)?  loadMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinOrdersLoad() when load != null:
return load(_that);case _CoinOrdersLoadMore() when loadMore != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinOrdersLoad value)  load,required TResult Function( _CoinOrdersLoadMore value)  loadMore,}){
final _that = this;
switch (_that) {
case _CoinOrdersLoad():
return load(_that);case _CoinOrdersLoadMore():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinOrdersLoad value)?  load,TResult? Function( _CoinOrdersLoadMore value)?  loadMore,}){
final _that = this;
switch (_that) {
case _CoinOrdersLoad() when load != null:
return load(_that);case _CoinOrdersLoadMore() when loadMore != null:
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
case _CoinOrdersLoad() when load != null:
return load();case _CoinOrdersLoadMore() when loadMore != null:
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
case _CoinOrdersLoad():
return load();case _CoinOrdersLoadMore():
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
case _CoinOrdersLoad() when load != null:
return load();case _CoinOrdersLoadMore() when loadMore != null:
return loadMore();case _:
  return null;

}
}

}

/// @nodoc


class _CoinOrdersLoad implements CoinOrdersEvent {
   _CoinOrdersLoad();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinOrdersLoad);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinOrdersEvent.load()';
}


}




/// @nodoc


class _CoinOrdersLoadMore implements CoinOrdersEvent {
   _CoinOrdersLoadMore();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinOrdersLoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinOrdersEvent.loadMore()';
}


}




/// @nodoc
mixin _$CoinOrdersState {

 List<CoinOrder> get orders; int get page; bool get hasMore; bool get isLoading; bool get isLoadingMore; bool get loadFailed; String? get errorMessage;
/// Create a copy of CoinOrdersState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinOrdersStateCopyWith<CoinOrdersState> get copyWith => _$CoinOrdersStateCopyWithImpl<CoinOrdersState>(this as CoinOrdersState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinOrdersState&&const DeepCollectionEquality().equals(other.orders, orders)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(orders),page,hasMore,isLoading,isLoadingMore,loadFailed,errorMessage);

@override
String toString() {
  return 'CoinOrdersState(orders: $orders, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, loadFailed: $loadFailed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinOrdersStateCopyWith<$Res>  {
  factory $CoinOrdersStateCopyWith(CoinOrdersState value, $Res Function(CoinOrdersState) _then) = _$CoinOrdersStateCopyWithImpl;
@useResult
$Res call({
 List<CoinOrder> orders, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool loadFailed, String? errorMessage
});




}
/// @nodoc
class _$CoinOrdersStateCopyWithImpl<$Res>
    implements $CoinOrdersStateCopyWith<$Res> {
  _$CoinOrdersStateCopyWithImpl(this._self, this._then);

  final CoinOrdersState _self;
  final $Res Function(CoinOrdersState) _then;

/// Create a copy of CoinOrdersState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orders = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? loadFailed = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
orders: null == orders ? _self.orders : orders // ignore: cast_nullable_to_non_nullable
as List<CoinOrder>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinOrdersState].
extension CoinOrdersStatePatterns on CoinOrdersState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinOrdersState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinOrdersState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinOrdersState value)  $default,){
final _that = this;
switch (_that) {
case _CoinOrdersState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinOrdersState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinOrdersState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoinOrder> orders,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinOrdersState() when $default != null:
return $default(_that.orders,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoinOrder> orders,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinOrdersState():
return $default(_that.orders,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoinOrder> orders,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinOrdersState() when $default != null:
return $default(_that.orders,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinOrdersState implements CoinOrdersState {
  const _CoinOrdersState({final  List<CoinOrder> orders = const [], this.page = 1, this.hasMore = false, this.isLoading = false, this.isLoadingMore = false, this.loadFailed = false, this.errorMessage}): _orders = orders;
  

 final  List<CoinOrder> _orders;
@override@JsonKey() List<CoinOrder> get orders {
  if (_orders is EqualUnmodifiableListView) return _orders;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_orders);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool loadFailed;
@override final  String? errorMessage;

/// Create a copy of CoinOrdersState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinOrdersStateCopyWith<_CoinOrdersState> get copyWith => __$CoinOrdersStateCopyWithImpl<_CoinOrdersState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinOrdersState&&const DeepCollectionEquality().equals(other._orders, _orders)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_orders),page,hasMore,isLoading,isLoadingMore,loadFailed,errorMessage);

@override
String toString() {
  return 'CoinOrdersState(orders: $orders, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, loadFailed: $loadFailed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinOrdersStateCopyWith<$Res> implements $CoinOrdersStateCopyWith<$Res> {
  factory _$CoinOrdersStateCopyWith(_CoinOrdersState value, $Res Function(_CoinOrdersState) _then) = __$CoinOrdersStateCopyWithImpl;
@override @useResult
$Res call({
 List<CoinOrder> orders, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool loadFailed, String? errorMessage
});




}
/// @nodoc
class __$CoinOrdersStateCopyWithImpl<$Res>
    implements _$CoinOrdersStateCopyWith<$Res> {
  __$CoinOrdersStateCopyWithImpl(this._self, this._then);

  final _CoinOrdersState _self;
  final $Res Function(_CoinOrdersState) _then;

/// Create a copy of CoinOrdersState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orders = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? loadFailed = null,Object? errorMessage = freezed,}) {
  return _then(_CoinOrdersState(
orders: null == orders ? _self._orders : orders // ignore: cast_nullable_to_non_nullable
as List<CoinOrder>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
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

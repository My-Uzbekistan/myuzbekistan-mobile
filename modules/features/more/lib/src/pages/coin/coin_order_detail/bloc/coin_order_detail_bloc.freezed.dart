// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_order_detail_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinOrderDetailEvent {

 int get orderId; CoinOrder? get initial;
/// Create a copy of CoinOrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinOrderDetailEventCopyWith<CoinOrderDetailEvent> get copyWith => _$CoinOrderDetailEventCopyWithImpl<CoinOrderDetailEvent>(this as CoinOrderDetailEvent, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinOrderDetailEvent&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.initial, initial) || other.initial == initial));
}


@override
int get hashCode => Object.hash(runtimeType,orderId,initial);

@override
String toString() {
  return 'CoinOrderDetailEvent(orderId: $orderId, initial: $initial)';
}


}

/// @nodoc
abstract mixin class $CoinOrderDetailEventCopyWith<$Res>  {
  factory $CoinOrderDetailEventCopyWith(CoinOrderDetailEvent value, $Res Function(CoinOrderDetailEvent) _then) = _$CoinOrderDetailEventCopyWithImpl;
@useResult
$Res call({
 int orderId, CoinOrder? initial
});




}
/// @nodoc
class _$CoinOrderDetailEventCopyWithImpl<$Res>
    implements $CoinOrderDetailEventCopyWith<$Res> {
  _$CoinOrderDetailEventCopyWithImpl(this._self, this._then);

  final CoinOrderDetailEvent _self;
  final $Res Function(CoinOrderDetailEvent) _then;

/// Create a copy of CoinOrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? orderId = null,Object? initial = freezed,}) {
  return _then(_self.copyWith(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,initial: freezed == initial ? _self.initial : initial // ignore: cast_nullable_to_non_nullable
as CoinOrder?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinOrderDetailEvent].
extension CoinOrderDetailEventPatterns on CoinOrderDetailEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinOrderDetailLoad value)?  load,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinOrderDetailLoad() when load != null:
return load(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinOrderDetailLoad value)  load,}){
final _that = this;
switch (_that) {
case _CoinOrderDetailLoad():
return load(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinOrderDetailLoad value)?  load,}){
final _that = this;
switch (_that) {
case _CoinOrderDetailLoad() when load != null:
return load(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int orderId,  CoinOrder? initial)?  load,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinOrderDetailLoad() when load != null:
return load(_that.orderId,_that.initial);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int orderId,  CoinOrder? initial)  load,}) {final _that = this;
switch (_that) {
case _CoinOrderDetailLoad():
return load(_that.orderId,_that.initial);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int orderId,  CoinOrder? initial)?  load,}) {final _that = this;
switch (_that) {
case _CoinOrderDetailLoad() when load != null:
return load(_that.orderId,_that.initial);case _:
  return null;

}
}

}

/// @nodoc


class _CoinOrderDetailLoad implements CoinOrderDetailEvent {
   _CoinOrderDetailLoad({required this.orderId, this.initial});
  

@override final  int orderId;
@override final  CoinOrder? initial;

/// Create a copy of CoinOrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinOrderDetailLoadCopyWith<_CoinOrderDetailLoad> get copyWith => __$CoinOrderDetailLoadCopyWithImpl<_CoinOrderDetailLoad>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinOrderDetailLoad&&(identical(other.orderId, orderId) || other.orderId == orderId)&&(identical(other.initial, initial) || other.initial == initial));
}


@override
int get hashCode => Object.hash(runtimeType,orderId,initial);

@override
String toString() {
  return 'CoinOrderDetailEvent.load(orderId: $orderId, initial: $initial)';
}


}

/// @nodoc
abstract mixin class _$CoinOrderDetailLoadCopyWith<$Res> implements $CoinOrderDetailEventCopyWith<$Res> {
  factory _$CoinOrderDetailLoadCopyWith(_CoinOrderDetailLoad value, $Res Function(_CoinOrderDetailLoad) _then) = __$CoinOrderDetailLoadCopyWithImpl;
@override @useResult
$Res call({
 int orderId, CoinOrder? initial
});




}
/// @nodoc
class __$CoinOrderDetailLoadCopyWithImpl<$Res>
    implements _$CoinOrderDetailLoadCopyWith<$Res> {
  __$CoinOrderDetailLoadCopyWithImpl(this._self, this._then);

  final _CoinOrderDetailLoad _self;
  final $Res Function(_CoinOrderDetailLoad) _then;

/// Create a copy of CoinOrderDetailEvent
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? orderId = null,Object? initial = freezed,}) {
  return _then(_CoinOrderDetailLoad(
orderId: null == orderId ? _self.orderId : orderId // ignore: cast_nullable_to_non_nullable
as int,initial: freezed == initial ? _self.initial : initial // ignore: cast_nullable_to_non_nullable
as CoinOrder?,
  ));
}


}

/// @nodoc
mixin _$CoinOrderDetailState {

 CoinOrder? get order; bool get isLoading; bool get loadFailed; bool get notFound; String? get errorMessage;
/// Create a copy of CoinOrderDetailState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinOrderDetailStateCopyWith<CoinOrderDetailState> get copyWith => _$CoinOrderDetailStateCopyWithImpl<CoinOrderDetailState>(this as CoinOrderDetailState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinOrderDetailState&&(identical(other.order, order) || other.order == order)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.notFound, notFound) || other.notFound == notFound)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,order,isLoading,loadFailed,notFound,errorMessage);

@override
String toString() {
  return 'CoinOrderDetailState(order: $order, isLoading: $isLoading, loadFailed: $loadFailed, notFound: $notFound, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinOrderDetailStateCopyWith<$Res>  {
  factory $CoinOrderDetailStateCopyWith(CoinOrderDetailState value, $Res Function(CoinOrderDetailState) _then) = _$CoinOrderDetailStateCopyWithImpl;
@useResult
$Res call({
 CoinOrder? order, bool isLoading, bool loadFailed, bool notFound, String? errorMessage
});




}
/// @nodoc
class _$CoinOrderDetailStateCopyWithImpl<$Res>
    implements $CoinOrderDetailStateCopyWith<$Res> {
  _$CoinOrderDetailStateCopyWithImpl(this._self, this._then);

  final CoinOrderDetailState _self;
  final $Res Function(CoinOrderDetailState) _then;

/// Create a copy of CoinOrderDetailState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? order = freezed,Object? isLoading = null,Object? loadFailed = null,Object? notFound = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as CoinOrder?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,notFound: null == notFound ? _self.notFound : notFound // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinOrderDetailState].
extension CoinOrderDetailStatePatterns on CoinOrderDetailState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinOrderDetailState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinOrderDetailState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinOrderDetailState value)  $default,){
final _that = this;
switch (_that) {
case _CoinOrderDetailState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinOrderDetailState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinOrderDetailState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoinOrder? order,  bool isLoading,  bool loadFailed,  bool notFound,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinOrderDetailState() when $default != null:
return $default(_that.order,_that.isLoading,_that.loadFailed,_that.notFound,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoinOrder? order,  bool isLoading,  bool loadFailed,  bool notFound,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinOrderDetailState():
return $default(_that.order,_that.isLoading,_that.loadFailed,_that.notFound,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoinOrder? order,  bool isLoading,  bool loadFailed,  bool notFound,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinOrderDetailState() when $default != null:
return $default(_that.order,_that.isLoading,_that.loadFailed,_that.notFound,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinOrderDetailState implements CoinOrderDetailState {
  const _CoinOrderDetailState({this.order, this.isLoading = false, this.loadFailed = false, this.notFound = false, this.errorMessage});
  

@override final  CoinOrder? order;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool loadFailed;
@override@JsonKey() final  bool notFound;
@override final  String? errorMessage;

/// Create a copy of CoinOrderDetailState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinOrderDetailStateCopyWith<_CoinOrderDetailState> get copyWith => __$CoinOrderDetailStateCopyWithImpl<_CoinOrderDetailState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinOrderDetailState&&(identical(other.order, order) || other.order == order)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.notFound, notFound) || other.notFound == notFound)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,order,isLoading,loadFailed,notFound,errorMessage);

@override
String toString() {
  return 'CoinOrderDetailState(order: $order, isLoading: $isLoading, loadFailed: $loadFailed, notFound: $notFound, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinOrderDetailStateCopyWith<$Res> implements $CoinOrderDetailStateCopyWith<$Res> {
  factory _$CoinOrderDetailStateCopyWith(_CoinOrderDetailState value, $Res Function(_CoinOrderDetailState) _then) = __$CoinOrderDetailStateCopyWithImpl;
@override @useResult
$Res call({
 CoinOrder? order, bool isLoading, bool loadFailed, bool notFound, String? errorMessage
});




}
/// @nodoc
class __$CoinOrderDetailStateCopyWithImpl<$Res>
    implements _$CoinOrderDetailStateCopyWith<$Res> {
  __$CoinOrderDetailStateCopyWithImpl(this._self, this._then);

  final _CoinOrderDetailState _self;
  final $Res Function(_CoinOrderDetailState) _then;

/// Create a copy of CoinOrderDetailState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? order = freezed,Object? isLoading = null,Object? loadFailed = null,Object? notFound = null,Object? errorMessage = freezed,}) {
  return _then(_CoinOrderDetailState(
order: freezed == order ? _self.order : order // ignore: cast_nullable_to_non_nullable
as CoinOrder?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,notFound: null == notFound ? _self.notFound : notFound // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

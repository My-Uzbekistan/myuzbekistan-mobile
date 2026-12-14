// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_cubit.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinState {

 bool get enabled; bool get isLoading; CoinBalance? get balance;
/// Create a copy of CoinState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinStateCopyWith<CoinState> get copyWith => _$CoinStateCopyWithImpl<CoinState>(this as CoinState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.balance, balance) || other.balance == balance));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,isLoading,balance);

@override
String toString() {
  return 'CoinState(enabled: $enabled, isLoading: $isLoading, balance: $balance)';
}


}

/// @nodoc
abstract mixin class $CoinStateCopyWith<$Res>  {
  factory $CoinStateCopyWith(CoinState value, $Res Function(CoinState) _then) = _$CoinStateCopyWithImpl;
@useResult
$Res call({
 bool enabled, bool isLoading, CoinBalance? balance
});




}
/// @nodoc
class _$CoinStateCopyWithImpl<$Res>
    implements $CoinStateCopyWith<$Res> {
  _$CoinStateCopyWithImpl(this._self, this._then);

  final CoinState _self;
  final $Res Function(CoinState) _then;

/// Create a copy of CoinState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? enabled = null,Object? isLoading = null,Object? balance = freezed,}) {
  return _then(_self.copyWith(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as CoinBalance?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinState].
extension CoinStatePatterns on CoinState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinState value)  $default,){
final _that = this;
switch (_that) {
case _CoinState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( bool enabled,  bool isLoading,  CoinBalance? balance)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinState() when $default != null:
return $default(_that.enabled,_that.isLoading,_that.balance);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( bool enabled,  bool isLoading,  CoinBalance? balance)  $default,) {final _that = this;
switch (_that) {
case _CoinState():
return $default(_that.enabled,_that.isLoading,_that.balance);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( bool enabled,  bool isLoading,  CoinBalance? balance)?  $default,) {final _that = this;
switch (_that) {
case _CoinState() when $default != null:
return $default(_that.enabled,_that.isLoading,_that.balance);case _:
  return null;

}
}

}

/// @nodoc


class _CoinState extends CoinState {
  const _CoinState({this.enabled = false, this.isLoading = false, this.balance}): super._();
  

@override@JsonKey() final  bool enabled;
@override@JsonKey() final  bool isLoading;
@override final  CoinBalance? balance;

/// Create a copy of CoinState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinStateCopyWith<_CoinState> get copyWith => __$CoinStateCopyWithImpl<_CoinState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinState&&(identical(other.enabled, enabled) || other.enabled == enabled)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.balance, balance) || other.balance == balance));
}


@override
int get hashCode => Object.hash(runtimeType,enabled,isLoading,balance);

@override
String toString() {
  return 'CoinState(enabled: $enabled, isLoading: $isLoading, balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$CoinStateCopyWith<$Res> implements $CoinStateCopyWith<$Res> {
  factory _$CoinStateCopyWith(_CoinState value, $Res Function(_CoinState) _then) = __$CoinStateCopyWithImpl;
@override @useResult
$Res call({
 bool enabled, bool isLoading, CoinBalance? balance
});




}
/// @nodoc
class __$CoinStateCopyWithImpl<$Res>
    implements _$CoinStateCopyWith<$Res> {
  __$CoinStateCopyWithImpl(this._self, this._then);

  final _CoinState _self;
  final $Res Function(_CoinState) _then;

/// Create a copy of CoinState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? enabled = null,Object? isLoading = null,Object? balance = freezed,}) {
  return _then(_CoinState(
enabled: null == enabled ? _self.enabled : enabled // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,balance: freezed == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as CoinBalance?,
  ));
}


}

// dart format on

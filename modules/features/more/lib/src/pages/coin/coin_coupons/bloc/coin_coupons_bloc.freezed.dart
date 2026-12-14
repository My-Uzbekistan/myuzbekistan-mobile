// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_coupons_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinCouponsEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinCouponsEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinCouponsEvent()';
}


}

/// @nodoc
class $CoinCouponsEventCopyWith<$Res>  {
$CoinCouponsEventCopyWith(CoinCouponsEvent _, $Res Function(CoinCouponsEvent) __);
}


/// Adds pattern-matching-related methods to [CoinCouponsEvent].
extension CoinCouponsEventPatterns on CoinCouponsEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinCouponsLoad value)?  load,TResult Function( _CoinCouponsSelectArchive value)?  selectArchive,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinCouponsLoad() when load != null:
return load(_that);case _CoinCouponsSelectArchive() when selectArchive != null:
return selectArchive(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinCouponsLoad value)  load,required TResult Function( _CoinCouponsSelectArchive value)  selectArchive,}){
final _that = this;
switch (_that) {
case _CoinCouponsLoad():
return load(_that);case _CoinCouponsSelectArchive():
return selectArchive(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinCouponsLoad value)?  load,TResult? Function( _CoinCouponsSelectArchive value)?  selectArchive,}){
final _that = this;
switch (_that) {
case _CoinCouponsLoad() when load != null:
return load(_that);case _CoinCouponsSelectArchive() when selectArchive != null:
return selectArchive(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( bool showArchive)?  selectArchive,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinCouponsLoad() when load != null:
return load();case _CoinCouponsSelectArchive() when selectArchive != null:
return selectArchive(_that.showArchive);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( bool showArchive)  selectArchive,}) {final _that = this;
switch (_that) {
case _CoinCouponsLoad():
return load();case _CoinCouponsSelectArchive():
return selectArchive(_that.showArchive);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( bool showArchive)?  selectArchive,}) {final _that = this;
switch (_that) {
case _CoinCouponsLoad() when load != null:
return load();case _CoinCouponsSelectArchive() when selectArchive != null:
return selectArchive(_that.showArchive);case _:
  return null;

}
}

}

/// @nodoc


class _CoinCouponsLoad implements CoinCouponsEvent {
   _CoinCouponsLoad();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinCouponsLoad);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinCouponsEvent.load()';
}


}




/// @nodoc


class _CoinCouponsSelectArchive implements CoinCouponsEvent {
   _CoinCouponsSelectArchive({required this.showArchive});
  

 final  bool showArchive;

/// Create a copy of CoinCouponsEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinCouponsSelectArchiveCopyWith<_CoinCouponsSelectArchive> get copyWith => __$CoinCouponsSelectArchiveCopyWithImpl<_CoinCouponsSelectArchive>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinCouponsSelectArchive&&(identical(other.showArchive, showArchive) || other.showArchive == showArchive));
}


@override
int get hashCode => Object.hash(runtimeType,showArchive);

@override
String toString() {
  return 'CoinCouponsEvent.selectArchive(showArchive: $showArchive)';
}


}

/// @nodoc
abstract mixin class _$CoinCouponsSelectArchiveCopyWith<$Res> implements $CoinCouponsEventCopyWith<$Res> {
  factory _$CoinCouponsSelectArchiveCopyWith(_CoinCouponsSelectArchive value, $Res Function(_CoinCouponsSelectArchive) _then) = __$CoinCouponsSelectArchiveCopyWithImpl;
@useResult
$Res call({
 bool showArchive
});




}
/// @nodoc
class __$CoinCouponsSelectArchiveCopyWithImpl<$Res>
    implements _$CoinCouponsSelectArchiveCopyWith<$Res> {
  __$CoinCouponsSelectArchiveCopyWithImpl(this._self, this._then);

  final _CoinCouponsSelectArchive _self;
  final $Res Function(_CoinCouponsSelectArchive) _then;

/// Create a copy of CoinCouponsEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? showArchive = null,}) {
  return _then(_CoinCouponsSelectArchive(
showArchive: null == showArchive ? _self.showArchive : showArchive // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc
mixin _$CoinCouponsState {

 List<CoinCoupon> get coupons; bool get showArchive; bool get isLoading; String? get errorMessage;
/// Create a copy of CoinCouponsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinCouponsStateCopyWith<CoinCouponsState> get copyWith => _$CoinCouponsStateCopyWithImpl<CoinCouponsState>(this as CoinCouponsState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinCouponsState&&const DeepCollectionEquality().equals(other.coupons, coupons)&&(identical(other.showArchive, showArchive) || other.showArchive == showArchive)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(coupons),showArchive,isLoading,errorMessage);

@override
String toString() {
  return 'CoinCouponsState(coupons: $coupons, showArchive: $showArchive, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinCouponsStateCopyWith<$Res>  {
  factory $CoinCouponsStateCopyWith(CoinCouponsState value, $Res Function(CoinCouponsState) _then) = _$CoinCouponsStateCopyWithImpl;
@useResult
$Res call({
 List<CoinCoupon> coupons, bool showArchive, bool isLoading, String? errorMessage
});




}
/// @nodoc
class _$CoinCouponsStateCopyWithImpl<$Res>
    implements $CoinCouponsStateCopyWith<$Res> {
  _$CoinCouponsStateCopyWithImpl(this._self, this._then);

  final CoinCouponsState _self;
  final $Res Function(CoinCouponsState) _then;

/// Create a copy of CoinCouponsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? coupons = null,Object? showArchive = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
coupons: null == coupons ? _self.coupons : coupons // ignore: cast_nullable_to_non_nullable
as List<CoinCoupon>,showArchive: null == showArchive ? _self.showArchive : showArchive // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinCouponsState].
extension CoinCouponsStatePatterns on CoinCouponsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinCouponsState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinCouponsState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinCouponsState value)  $default,){
final _that = this;
switch (_that) {
case _CoinCouponsState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinCouponsState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinCouponsState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoinCoupon> coupons,  bool showArchive,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinCouponsState() when $default != null:
return $default(_that.coupons,_that.showArchive,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoinCoupon> coupons,  bool showArchive,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinCouponsState():
return $default(_that.coupons,_that.showArchive,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoinCoupon> coupons,  bool showArchive,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinCouponsState() when $default != null:
return $default(_that.coupons,_that.showArchive,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinCouponsState extends CoinCouponsState {
  const _CoinCouponsState({final  List<CoinCoupon> coupons = const [], this.showArchive = false, this.isLoading = false, this.errorMessage}): _coupons = coupons,super._();
  

 final  List<CoinCoupon> _coupons;
@override@JsonKey() List<CoinCoupon> get coupons {
  if (_coupons is EqualUnmodifiableListView) return _coupons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_coupons);
}

@override@JsonKey() final  bool showArchive;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of CoinCouponsState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinCouponsStateCopyWith<_CoinCouponsState> get copyWith => __$CoinCouponsStateCopyWithImpl<_CoinCouponsState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinCouponsState&&const DeepCollectionEquality().equals(other._coupons, _coupons)&&(identical(other.showArchive, showArchive) || other.showArchive == showArchive)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_coupons),showArchive,isLoading,errorMessage);

@override
String toString() {
  return 'CoinCouponsState(coupons: $coupons, showArchive: $showArchive, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinCouponsStateCopyWith<$Res> implements $CoinCouponsStateCopyWith<$Res> {
  factory _$CoinCouponsStateCopyWith(_CoinCouponsState value, $Res Function(_CoinCouponsState) _then) = __$CoinCouponsStateCopyWithImpl;
@override @useResult
$Res call({
 List<CoinCoupon> coupons, bool showArchive, bool isLoading, String? errorMessage
});




}
/// @nodoc
class __$CoinCouponsStateCopyWithImpl<$Res>
    implements _$CoinCouponsStateCopyWith<$Res> {
  __$CoinCouponsStateCopyWithImpl(this._self, this._then);

  final _CoinCouponsState _self;
  final $Res Function(_CoinCouponsState) _then;

/// Create a copy of CoinCouponsState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? coupons = null,Object? showArchive = null,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_CoinCouponsState(
coupons: null == coupons ? _self._coupons : coupons // ignore: cast_nullable_to_non_nullable
as List<CoinCoupon>,showArchive: null == showArchive ? _self.showArchive : showArchive // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

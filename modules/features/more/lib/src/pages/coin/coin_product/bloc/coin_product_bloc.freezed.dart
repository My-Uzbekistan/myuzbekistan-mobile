// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_product_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinProductEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinProductEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinProductEvent()';
}


}

/// @nodoc
class $CoinProductEventCopyWith<$Res>  {
$CoinProductEventCopyWith(CoinProductEvent _, $Res Function(CoinProductEvent) __);
}


/// Adds pattern-matching-related methods to [CoinProductEvent].
extension CoinProductEventPatterns on CoinProductEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinProductLoad value)?  load,TResult Function( _CoinProductSyncBalance value)?  syncBalance,TResult Function( _CoinProductPurchase value)?  purchase,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that);case _CoinProductSyncBalance() when syncBalance != null:
return syncBalance(_that);case _CoinProductPurchase() when purchase != null:
return purchase(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinProductLoad value)  load,required TResult Function( _CoinProductSyncBalance value)  syncBalance,required TResult Function( _CoinProductPurchase value)  purchase,}){
final _that = this;
switch (_that) {
case _CoinProductLoad():
return load(_that);case _CoinProductSyncBalance():
return syncBalance(_that);case _CoinProductPurchase():
return purchase(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinProductLoad value)?  load,TResult? Function( _CoinProductSyncBalance value)?  syncBalance,TResult? Function( _CoinProductPurchase value)?  purchase,}){
final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that);case _CoinProductSyncBalance() when syncBalance != null:
return syncBalance(_that);case _CoinProductPurchase() when purchase != null:
return purchase(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int productId,  bool silent)?  load,TResult Function( int balance)?  syncBalance,TResult Function()?  purchase,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that.productId,_that.silent);case _CoinProductSyncBalance() when syncBalance != null:
return syncBalance(_that.balance);case _CoinProductPurchase() when purchase != null:
return purchase();case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int productId,  bool silent)  load,required TResult Function( int balance)  syncBalance,required TResult Function()  purchase,}) {final _that = this;
switch (_that) {
case _CoinProductLoad():
return load(_that.productId,_that.silent);case _CoinProductSyncBalance():
return syncBalance(_that.balance);case _CoinProductPurchase():
return purchase();case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int productId,  bool silent)?  load,TResult? Function( int balance)?  syncBalance,TResult? Function()?  purchase,}) {final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that.productId,_that.silent);case _CoinProductSyncBalance() when syncBalance != null:
return syncBalance(_that.balance);case _CoinProductPurchase() when purchase != null:
return purchase();case _:
  return null;

}
}

}

/// @nodoc


class _CoinProductLoad implements CoinProductEvent {
   _CoinProductLoad({required this.productId, this.silent = false});
  

 final  int productId;
@JsonKey() final  bool silent;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinProductLoadCopyWith<_CoinProductLoad> get copyWith => __$CoinProductLoadCopyWithImpl<_CoinProductLoad>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductLoad&&(identical(other.productId, productId) || other.productId == productId)&&(identical(other.silent, silent) || other.silent == silent));
}


@override
int get hashCode => Object.hash(runtimeType,productId,silent);

@override
String toString() {
  return 'CoinProductEvent.load(productId: $productId, silent: $silent)';
}


}

/// @nodoc
abstract mixin class _$CoinProductLoadCopyWith<$Res> implements $CoinProductEventCopyWith<$Res> {
  factory _$CoinProductLoadCopyWith(_CoinProductLoad value, $Res Function(_CoinProductLoad) _then) = __$CoinProductLoadCopyWithImpl;
@useResult
$Res call({
 int productId, bool silent
});




}
/// @nodoc
class __$CoinProductLoadCopyWithImpl<$Res>
    implements _$CoinProductLoadCopyWith<$Res> {
  __$CoinProductLoadCopyWithImpl(this._self, this._then);

  final _CoinProductLoad _self;
  final $Res Function(_CoinProductLoad) _then;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? productId = null,Object? silent = null,}) {
  return _then(_CoinProductLoad(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,silent: null == silent ? _self.silent : silent // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

/// @nodoc


class _CoinProductSyncBalance implements CoinProductEvent {
   _CoinProductSyncBalance({required this.balance});
  

 final  int balance;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinProductSyncBalanceCopyWith<_CoinProductSyncBalance> get copyWith => __$CoinProductSyncBalanceCopyWithImpl<_CoinProductSyncBalance>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductSyncBalance&&(identical(other.balance, balance) || other.balance == balance));
}


@override
int get hashCode => Object.hash(runtimeType,balance);

@override
String toString() {
  return 'CoinProductEvent.syncBalance(balance: $balance)';
}


}

/// @nodoc
abstract mixin class _$CoinProductSyncBalanceCopyWith<$Res> implements $CoinProductEventCopyWith<$Res> {
  factory _$CoinProductSyncBalanceCopyWith(_CoinProductSyncBalance value, $Res Function(_CoinProductSyncBalance) _then) = __$CoinProductSyncBalanceCopyWithImpl;
@useResult
$Res call({
 int balance
});




}
/// @nodoc
class __$CoinProductSyncBalanceCopyWithImpl<$Res>
    implements _$CoinProductSyncBalanceCopyWith<$Res> {
  __$CoinProductSyncBalanceCopyWithImpl(this._self, this._then);

  final _CoinProductSyncBalance _self;
  final $Res Function(_CoinProductSyncBalance) _then;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? balance = null,}) {
  return _then(_CoinProductSyncBalance(
balance: null == balance ? _self.balance : balance // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CoinProductPurchase implements CoinProductEvent {
   _CoinProductPurchase();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductPurchase);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinProductEvent.purchase()';
}


}




/// @nodoc
mixin _$CoinProductState {

 CoinProductDetail? get product; bool get isLoading; bool get loadFailed; bool get notFound; bool get isPurchasing; String? get idempotencyKey; CoinPurchase? get purchase; String? get errorMessage;
/// Create a copy of CoinProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinProductStateCopyWith<CoinProductState> get copyWith => _$CoinProductStateCopyWithImpl<CoinProductState>(this as CoinProductState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinProductState&&(identical(other.product, product) || other.product == product)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.notFound, notFound) || other.notFound == notFound)&&(identical(other.isPurchasing, isPurchasing) || other.isPurchasing == isPurchasing)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.purchase, purchase) || other.purchase == purchase)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,product,isLoading,loadFailed,notFound,isPurchasing,idempotencyKey,purchase,errorMessage);

@override
String toString() {
  return 'CoinProductState(product: $product, isLoading: $isLoading, loadFailed: $loadFailed, notFound: $notFound, isPurchasing: $isPurchasing, idempotencyKey: $idempotencyKey, purchase: $purchase, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinProductStateCopyWith<$Res>  {
  factory $CoinProductStateCopyWith(CoinProductState value, $Res Function(CoinProductState) _then) = _$CoinProductStateCopyWithImpl;
@useResult
$Res call({
 CoinProductDetail? product, bool isLoading, bool loadFailed, bool notFound, bool isPurchasing, String? idempotencyKey, CoinPurchase? purchase, String? errorMessage
});




}
/// @nodoc
class _$CoinProductStateCopyWithImpl<$Res>
    implements $CoinProductStateCopyWith<$Res> {
  _$CoinProductStateCopyWithImpl(this._self, this._then);

  final CoinProductState _self;
  final $Res Function(CoinProductState) _then;

/// Create a copy of CoinProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? product = freezed,Object? isLoading = null,Object? loadFailed = null,Object? notFound = null,Object? isPurchasing = null,Object? idempotencyKey = freezed,Object? purchase = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as CoinProductDetail?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,notFound: null == notFound ? _self.notFound : notFound // ignore: cast_nullable_to_non_nullable
as bool,isPurchasing: null == isPurchasing ? _self.isPurchasing : isPurchasing // ignore: cast_nullable_to_non_nullable
as bool,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,purchase: freezed == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as CoinPurchase?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinProductState].
extension CoinProductStatePatterns on CoinProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinProductState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinProductState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinProductState value)  $default,){
final _that = this;
switch (_that) {
case _CoinProductState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinProductState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinProductState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoinProductDetail? product,  bool isLoading,  bool loadFailed,  bool notFound,  bool isPurchasing,  String? idempotencyKey,  CoinPurchase? purchase,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinProductState() when $default != null:
return $default(_that.product,_that.isLoading,_that.loadFailed,_that.notFound,_that.isPurchasing,_that.idempotencyKey,_that.purchase,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoinProductDetail? product,  bool isLoading,  bool loadFailed,  bool notFound,  bool isPurchasing,  String? idempotencyKey,  CoinPurchase? purchase,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinProductState():
return $default(_that.product,_that.isLoading,_that.loadFailed,_that.notFound,_that.isPurchasing,_that.idempotencyKey,_that.purchase,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoinProductDetail? product,  bool isLoading,  bool loadFailed,  bool notFound,  bool isPurchasing,  String? idempotencyKey,  CoinPurchase? purchase,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinProductState() when $default != null:
return $default(_that.product,_that.isLoading,_that.loadFailed,_that.notFound,_that.isPurchasing,_that.idempotencyKey,_that.purchase,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinProductState implements CoinProductState {
  const _CoinProductState({this.product, this.isLoading = false, this.loadFailed = false, this.notFound = false, this.isPurchasing = false, this.idempotencyKey, this.purchase, this.errorMessage});
  

@override final  CoinProductDetail? product;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool loadFailed;
@override@JsonKey() final  bool notFound;
@override@JsonKey() final  bool isPurchasing;
@override final  String? idempotencyKey;
@override final  CoinPurchase? purchase;
@override final  String? errorMessage;

/// Create a copy of CoinProductState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinProductStateCopyWith<_CoinProductState> get copyWith => __$CoinProductStateCopyWithImpl<_CoinProductState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductState&&(identical(other.product, product) || other.product == product)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.notFound, notFound) || other.notFound == notFound)&&(identical(other.isPurchasing, isPurchasing) || other.isPurchasing == isPurchasing)&&(identical(other.idempotencyKey, idempotencyKey) || other.idempotencyKey == idempotencyKey)&&(identical(other.purchase, purchase) || other.purchase == purchase)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,product,isLoading,loadFailed,notFound,isPurchasing,idempotencyKey,purchase,errorMessage);

@override
String toString() {
  return 'CoinProductState(product: $product, isLoading: $isLoading, loadFailed: $loadFailed, notFound: $notFound, isPurchasing: $isPurchasing, idempotencyKey: $idempotencyKey, purchase: $purchase, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinProductStateCopyWith<$Res> implements $CoinProductStateCopyWith<$Res> {
  factory _$CoinProductStateCopyWith(_CoinProductState value, $Res Function(_CoinProductState) _then) = __$CoinProductStateCopyWithImpl;
@override @useResult
$Res call({
 CoinProductDetail? product, bool isLoading, bool loadFailed, bool notFound, bool isPurchasing, String? idempotencyKey, CoinPurchase? purchase, String? errorMessage
});




}
/// @nodoc
class __$CoinProductStateCopyWithImpl<$Res>
    implements _$CoinProductStateCopyWith<$Res> {
  __$CoinProductStateCopyWithImpl(this._self, this._then);

  final _CoinProductState _self;
  final $Res Function(_CoinProductState) _then;

/// Create a copy of CoinProductState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? product = freezed,Object? isLoading = null,Object? loadFailed = null,Object? notFound = null,Object? isPurchasing = null,Object? idempotencyKey = freezed,Object? purchase = freezed,Object? errorMessage = freezed,}) {
  return _then(_CoinProductState(
product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as CoinProductDetail?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,notFound: null == notFound ? _self.notFound : notFound // ignore: cast_nullable_to_non_nullable
as bool,isPurchasing: null == isPurchasing ? _self.isPurchasing : isPurchasing // ignore: cast_nullable_to_non_nullable
as bool,idempotencyKey: freezed == idempotencyKey ? _self.idempotencyKey : idempotencyKey // ignore: cast_nullable_to_non_nullable
as String?,purchase: freezed == purchase ? _self.purchase : purchase // ignore: cast_nullable_to_non_nullable
as CoinPurchase?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

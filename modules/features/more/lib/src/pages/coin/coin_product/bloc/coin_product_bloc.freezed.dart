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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinProductLoad value)?  load,TResult Function( _CoinProductChangeQuantity value)?  changeQuantity,TResult Function( _CoinProductPurchase value)?  purchase,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that);case _CoinProductChangeQuantity() when changeQuantity != null:
return changeQuantity(_that);case _CoinProductPurchase() when purchase != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinProductLoad value)  load,required TResult Function( _CoinProductChangeQuantity value)  changeQuantity,required TResult Function( _CoinProductPurchase value)  purchase,}){
final _that = this;
switch (_that) {
case _CoinProductLoad():
return load(_that);case _CoinProductChangeQuantity():
return changeQuantity(_that);case _CoinProductPurchase():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinProductLoad value)?  load,TResult? Function( _CoinProductChangeQuantity value)?  changeQuantity,TResult? Function( _CoinProductPurchase value)?  purchase,}){
final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that);case _CoinProductChangeQuantity() when changeQuantity != null:
return changeQuantity(_that);case _CoinProductPurchase() when purchase != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function( int productId)?  load,TResult Function( int quantity)?  changeQuantity,TResult Function()?  purchase,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that.productId);case _CoinProductChangeQuantity() when changeQuantity != null:
return changeQuantity(_that.quantity);case _CoinProductPurchase() when purchase != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function( int productId)  load,required TResult Function( int quantity)  changeQuantity,required TResult Function()  purchase,}) {final _that = this;
switch (_that) {
case _CoinProductLoad():
return load(_that.productId);case _CoinProductChangeQuantity():
return changeQuantity(_that.quantity);case _CoinProductPurchase():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function( int productId)?  load,TResult? Function( int quantity)?  changeQuantity,TResult? Function()?  purchase,}) {final _that = this;
switch (_that) {
case _CoinProductLoad() when load != null:
return load(_that.productId);case _CoinProductChangeQuantity() when changeQuantity != null:
return changeQuantity(_that.quantity);case _CoinProductPurchase() when purchase != null:
return purchase();case _:
  return null;

}
}

}

/// @nodoc


class _CoinProductLoad implements CoinProductEvent {
   _CoinProductLoad({required this.productId});
  

 final  int productId;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinProductLoadCopyWith<_CoinProductLoad> get copyWith => __$CoinProductLoadCopyWithImpl<_CoinProductLoad>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductLoad&&(identical(other.productId, productId) || other.productId == productId));
}


@override
int get hashCode => Object.hash(runtimeType,productId);

@override
String toString() {
  return 'CoinProductEvent.load(productId: $productId)';
}


}

/// @nodoc
abstract mixin class _$CoinProductLoadCopyWith<$Res> implements $CoinProductEventCopyWith<$Res> {
  factory _$CoinProductLoadCopyWith(_CoinProductLoad value, $Res Function(_CoinProductLoad) _then) = __$CoinProductLoadCopyWithImpl;
@useResult
$Res call({
 int productId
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
@pragma('vm:prefer-inline') $Res call({Object? productId = null,}) {
  return _then(_CoinProductLoad(
productId: null == productId ? _self.productId : productId // ignore: cast_nullable_to_non_nullable
as int,
  ));
}


}

/// @nodoc


class _CoinProductChangeQuantity implements CoinProductEvent {
   _CoinProductChangeQuantity({required this.quantity});
  

 final  int quantity;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinProductChangeQuantityCopyWith<_CoinProductChangeQuantity> get copyWith => __$CoinProductChangeQuantityCopyWithImpl<_CoinProductChangeQuantity>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductChangeQuantity&&(identical(other.quantity, quantity) || other.quantity == quantity));
}


@override
int get hashCode => Object.hash(runtimeType,quantity);

@override
String toString() {
  return 'CoinProductEvent.changeQuantity(quantity: $quantity)';
}


}

/// @nodoc
abstract mixin class _$CoinProductChangeQuantityCopyWith<$Res> implements $CoinProductEventCopyWith<$Res> {
  factory _$CoinProductChangeQuantityCopyWith(_CoinProductChangeQuantity value, $Res Function(_CoinProductChangeQuantity) _then) = __$CoinProductChangeQuantityCopyWithImpl;
@useResult
$Res call({
 int quantity
});




}
/// @nodoc
class __$CoinProductChangeQuantityCopyWithImpl<$Res>
    implements _$CoinProductChangeQuantityCopyWith<$Res> {
  __$CoinProductChangeQuantityCopyWithImpl(this._self, this._then);

  final _CoinProductChangeQuantity _self;
  final $Res Function(_CoinProductChangeQuantity) _then;

/// Create a copy of CoinProductEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? quantity = null,}) {
  return _then(_CoinProductChangeQuantity(
quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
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

 CoinProduct? get product; int get quantity; bool get isLoading; bool get loadFailed; bool get isPurchasing; List<CoinCoupon>? get purchased; CoinPurchaseFailure? get failure; String? get errorMessage;
/// Create a copy of CoinProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinProductStateCopyWith<CoinProductState> get copyWith => _$CoinProductStateCopyWithImpl<CoinProductState>(this as CoinProductState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinProductState&&(identical(other.product, product) || other.product == product)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.isPurchasing, isPurchasing) || other.isPurchasing == isPurchasing)&&const DeepCollectionEquality().equals(other.purchased, purchased)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,product,quantity,isLoading,loadFailed,isPurchasing,const DeepCollectionEquality().hash(purchased),failure,errorMessage);

@override
String toString() {
  return 'CoinProductState(product: $product, quantity: $quantity, isLoading: $isLoading, loadFailed: $loadFailed, isPurchasing: $isPurchasing, purchased: $purchased, failure: $failure, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinProductStateCopyWith<$Res>  {
  factory $CoinProductStateCopyWith(CoinProductState value, $Res Function(CoinProductState) _then) = _$CoinProductStateCopyWithImpl;
@useResult
$Res call({
 CoinProduct? product, int quantity, bool isLoading, bool loadFailed, bool isPurchasing, List<CoinCoupon>? purchased, CoinPurchaseFailure? failure, String? errorMessage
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
@pragma('vm:prefer-inline') @override $Res call({Object? product = freezed,Object? quantity = null,Object? isLoading = null,Object? loadFailed = null,Object? isPurchasing = null,Object? purchased = freezed,Object? failure = freezed,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as CoinProduct?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,isPurchasing: null == isPurchasing ? _self.isPurchasing : isPurchasing // ignore: cast_nullable_to_non_nullable
as bool,purchased: freezed == purchased ? _self.purchased : purchased // ignore: cast_nullable_to_non_nullable
as List<CoinCoupon>?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CoinPurchaseFailure?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CoinProduct? product,  int quantity,  bool isLoading,  bool loadFailed,  bool isPurchasing,  List<CoinCoupon>? purchased,  CoinPurchaseFailure? failure,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinProductState() when $default != null:
return $default(_that.product,_that.quantity,_that.isLoading,_that.loadFailed,_that.isPurchasing,_that.purchased,_that.failure,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CoinProduct? product,  int quantity,  bool isLoading,  bool loadFailed,  bool isPurchasing,  List<CoinCoupon>? purchased,  CoinPurchaseFailure? failure,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinProductState():
return $default(_that.product,_that.quantity,_that.isLoading,_that.loadFailed,_that.isPurchasing,_that.purchased,_that.failure,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CoinProduct? product,  int quantity,  bool isLoading,  bool loadFailed,  bool isPurchasing,  List<CoinCoupon>? purchased,  CoinPurchaseFailure? failure,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinProductState() when $default != null:
return $default(_that.product,_that.quantity,_that.isLoading,_that.loadFailed,_that.isPurchasing,_that.purchased,_that.failure,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinProductState extends CoinProductState {
  const _CoinProductState({this.product, this.quantity = 1, this.isLoading = false, this.loadFailed = false, this.isPurchasing = false, final  List<CoinCoupon>? purchased, this.failure, this.errorMessage}): _purchased = purchased,super._();
  

@override final  CoinProduct? product;
@override@JsonKey() final  int quantity;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool loadFailed;
@override@JsonKey() final  bool isPurchasing;
 final  List<CoinCoupon>? _purchased;
@override List<CoinCoupon>? get purchased {
  final value = _purchased;
  if (value == null) return null;
  if (_purchased is EqualUnmodifiableListView) return _purchased;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  CoinPurchaseFailure? failure;
@override final  String? errorMessage;

/// Create a copy of CoinProductState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinProductStateCopyWith<_CoinProductState> get copyWith => __$CoinProductStateCopyWithImpl<_CoinProductState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinProductState&&(identical(other.product, product) || other.product == product)&&(identical(other.quantity, quantity) || other.quantity == quantity)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.isPurchasing, isPurchasing) || other.isPurchasing == isPurchasing)&&const DeepCollectionEquality().equals(other._purchased, _purchased)&&(identical(other.failure, failure) || other.failure == failure)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,product,quantity,isLoading,loadFailed,isPurchasing,const DeepCollectionEquality().hash(_purchased),failure,errorMessage);

@override
String toString() {
  return 'CoinProductState(product: $product, quantity: $quantity, isLoading: $isLoading, loadFailed: $loadFailed, isPurchasing: $isPurchasing, purchased: $purchased, failure: $failure, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinProductStateCopyWith<$Res> implements $CoinProductStateCopyWith<$Res> {
  factory _$CoinProductStateCopyWith(_CoinProductState value, $Res Function(_CoinProductState) _then) = __$CoinProductStateCopyWithImpl;
@override @useResult
$Res call({
 CoinProduct? product, int quantity, bool isLoading, bool loadFailed, bool isPurchasing, List<CoinCoupon>? purchased, CoinPurchaseFailure? failure, String? errorMessage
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
@override @pragma('vm:prefer-inline') $Res call({Object? product = freezed,Object? quantity = null,Object? isLoading = null,Object? loadFailed = null,Object? isPurchasing = null,Object? purchased = freezed,Object? failure = freezed,Object? errorMessage = freezed,}) {
  return _then(_CoinProductState(
product: freezed == product ? _self.product : product // ignore: cast_nullable_to_non_nullable
as CoinProduct?,quantity: null == quantity ? _self.quantity : quantity // ignore: cast_nullable_to_non_nullable
as int,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,isPurchasing: null == isPurchasing ? _self.isPurchasing : isPurchasing // ignore: cast_nullable_to_non_nullable
as bool,purchased: freezed == purchased ? _self._purchased : purchased // ignore: cast_nullable_to_non_nullable
as List<CoinCoupon>?,failure: freezed == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as CoinPurchaseFailure?,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

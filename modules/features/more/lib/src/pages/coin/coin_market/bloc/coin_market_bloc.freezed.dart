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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinMarketLoad value)?  load,TResult Function( _CoinMarketSelectCategory value)?  selectCategory,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load(_that);case _CoinMarketSelectCategory() when selectCategory != null:
return selectCategory(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinMarketLoad value)  load,required TResult Function( _CoinMarketSelectCategory value)  selectCategory,}){
final _that = this;
switch (_that) {
case _CoinMarketLoad():
return load(_that);case _CoinMarketSelectCategory():
return selectCategory(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinMarketLoad value)?  load,TResult? Function( _CoinMarketSelectCategory value)?  selectCategory,}){
final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load(_that);case _CoinMarketSelectCategory() when selectCategory != null:
return selectCategory(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  load,TResult Function( CoinProductCategory? category)?  selectCategory,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load();case _CoinMarketSelectCategory() when selectCategory != null:
return selectCategory(_that.category);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  load,required TResult Function( CoinProductCategory? category)  selectCategory,}) {final _that = this;
switch (_that) {
case _CoinMarketLoad():
return load();case _CoinMarketSelectCategory():
return selectCategory(_that.category);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  load,TResult? Function( CoinProductCategory? category)?  selectCategory,}) {final _that = this;
switch (_that) {
case _CoinMarketLoad() when load != null:
return load();case _CoinMarketSelectCategory() when selectCategory != null:
return selectCategory(_that.category);case _:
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


class _CoinMarketSelectCategory implements CoinMarketEvent {
   _CoinMarketSelectCategory({this.category});
  

 final  CoinProductCategory? category;

/// Create a copy of CoinMarketEvent
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinMarketSelectCategoryCopyWith<_CoinMarketSelectCategory> get copyWith => __$CoinMarketSelectCategoryCopyWithImpl<_CoinMarketSelectCategory>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinMarketSelectCategory&&(identical(other.category, category) || other.category == category));
}


@override
int get hashCode => Object.hash(runtimeType,category);

@override
String toString() {
  return 'CoinMarketEvent.selectCategory(category: $category)';
}


}

/// @nodoc
abstract mixin class _$CoinMarketSelectCategoryCopyWith<$Res> implements $CoinMarketEventCopyWith<$Res> {
  factory _$CoinMarketSelectCategoryCopyWith(_CoinMarketSelectCategory value, $Res Function(_CoinMarketSelectCategory) _then) = __$CoinMarketSelectCategoryCopyWithImpl;
@useResult
$Res call({
 CoinProductCategory? category
});




}
/// @nodoc
class __$CoinMarketSelectCategoryCopyWithImpl<$Res>
    implements _$CoinMarketSelectCategoryCopyWith<$Res> {
  __$CoinMarketSelectCategoryCopyWithImpl(this._self, this._then);

  final _CoinMarketSelectCategory _self;
  final $Res Function(_CoinMarketSelectCategory) _then;

/// Create a copy of CoinMarketEvent
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? category = freezed,}) {
  return _then(_CoinMarketSelectCategory(
category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CoinProductCategory?,
  ));
}


}

/// @nodoc
mixin _$CoinMarketState {

 List<CoinProduct> get products; CoinProductCategory? get category; bool get isLoading; String? get errorMessage;
/// Create a copy of CoinMarketState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinMarketStateCopyWith<CoinMarketState> get copyWith => _$CoinMarketStateCopyWithImpl<CoinMarketState>(this as CoinMarketState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinMarketState&&const DeepCollectionEquality().equals(other.products, products)&&(identical(other.category, category) || other.category == category)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(products),category,isLoading,errorMessage);

@override
String toString() {
  return 'CoinMarketState(products: $products, category: $category, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinMarketStateCopyWith<$Res>  {
  factory $CoinMarketStateCopyWith(CoinMarketState value, $Res Function(CoinMarketState) _then) = _$CoinMarketStateCopyWithImpl;
@useResult
$Res call({
 List<CoinProduct> products, CoinProductCategory? category, bool isLoading, String? errorMessage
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
@pragma('vm:prefer-inline') @override $Res call({Object? products = null,Object? category = freezed,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
products: null == products ? _self.products : products // ignore: cast_nullable_to_non_nullable
as List<CoinProduct>,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CoinProductCategory?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoinProduct> products,  CoinProductCategory? category,  bool isLoading,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinMarketState() when $default != null:
return $default(_that.products,_that.category,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoinProduct> products,  CoinProductCategory? category,  bool isLoading,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinMarketState():
return $default(_that.products,_that.category,_that.isLoading,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoinProduct> products,  CoinProductCategory? category,  bool isLoading,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinMarketState() when $default != null:
return $default(_that.products,_that.category,_that.isLoading,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinMarketState extends CoinMarketState {
  const _CoinMarketState({final  List<CoinProduct> products = const [], this.category, this.isLoading = false, this.errorMessage}): _products = products,super._();
  

 final  List<CoinProduct> _products;
@override@JsonKey() List<CoinProduct> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}

@override final  CoinProductCategory? category;
@override@JsonKey() final  bool isLoading;
@override final  String? errorMessage;

/// Create a copy of CoinMarketState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinMarketStateCopyWith<_CoinMarketState> get copyWith => __$CoinMarketStateCopyWithImpl<_CoinMarketState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinMarketState&&const DeepCollectionEquality().equals(other._products, _products)&&(identical(other.category, category) || other.category == category)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products),category,isLoading,errorMessage);

@override
String toString() {
  return 'CoinMarketState(products: $products, category: $category, isLoading: $isLoading, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinMarketStateCopyWith<$Res> implements $CoinMarketStateCopyWith<$Res> {
  factory _$CoinMarketStateCopyWith(_CoinMarketState value, $Res Function(_CoinMarketState) _then) = __$CoinMarketStateCopyWithImpl;
@override @useResult
$Res call({
 List<CoinProduct> products, CoinProductCategory? category, bool isLoading, String? errorMessage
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
@override @pragma('vm:prefer-inline') $Res call({Object? products = null,Object? category = freezed,Object? isLoading = null,Object? errorMessage = freezed,}) {
  return _then(_CoinMarketState(
products: null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<CoinProduct>,category: freezed == category ? _self.category : category // ignore: cast_nullable_to_non_nullable
as CoinProductCategory?,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}


}

// dart format on

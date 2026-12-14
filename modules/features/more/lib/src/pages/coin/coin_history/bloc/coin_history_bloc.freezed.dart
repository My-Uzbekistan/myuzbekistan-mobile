// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'coin_history_bloc.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CoinHistoryEvent {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinHistoryEvent);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinHistoryEvent()';
}


}

/// @nodoc
class $CoinHistoryEventCopyWith<$Res>  {
$CoinHistoryEventCopyWith(CoinHistoryEvent _, $Res Function(CoinHistoryEvent) __);
}


/// Adds pattern-matching-related methods to [CoinHistoryEvent].
extension CoinHistoryEventPatterns on CoinHistoryEvent {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _CoinHistoryLoad value)?  load,TResult Function( _CoinHistoryLoadMore value)?  loadMore,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinHistoryLoad() when load != null:
return load(_that);case _CoinHistoryLoadMore() when loadMore != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _CoinHistoryLoad value)  load,required TResult Function( _CoinHistoryLoadMore value)  loadMore,}){
final _that = this;
switch (_that) {
case _CoinHistoryLoad():
return load(_that);case _CoinHistoryLoadMore():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _CoinHistoryLoad value)?  load,TResult? Function( _CoinHistoryLoadMore value)?  loadMore,}){
final _that = this;
switch (_that) {
case _CoinHistoryLoad() when load != null:
return load(_that);case _CoinHistoryLoadMore() when loadMore != null:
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
case _CoinHistoryLoad() when load != null:
return load();case _CoinHistoryLoadMore() when loadMore != null:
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
case _CoinHistoryLoad():
return load();case _CoinHistoryLoadMore():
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
case _CoinHistoryLoad() when load != null:
return load();case _CoinHistoryLoadMore() when loadMore != null:
return loadMore();case _:
  return null;

}
}

}

/// @nodoc


class _CoinHistoryLoad implements CoinHistoryEvent {
   _CoinHistoryLoad();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinHistoryLoad);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinHistoryEvent.load()';
}


}




/// @nodoc


class _CoinHistoryLoadMore implements CoinHistoryEvent {
   _CoinHistoryLoadMore();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinHistoryLoadMore);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'CoinHistoryEvent.loadMore()';
}


}




/// @nodoc
mixin _$CoinHistoryState {

 List<CoinTransaction> get transactions; int get page; bool get hasMore; bool get isLoading; bool get isLoadingMore; bool get loadFailed; String? get errorMessage;
/// Create a copy of CoinHistoryState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CoinHistoryStateCopyWith<CoinHistoryState> get copyWith => _$CoinHistoryStateCopyWithImpl<CoinHistoryState>(this as CoinHistoryState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CoinHistoryState&&const DeepCollectionEquality().equals(other.transactions, transactions)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(transactions),page,hasMore,isLoading,isLoadingMore,loadFailed,errorMessage);

@override
String toString() {
  return 'CoinHistoryState(transactions: $transactions, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, loadFailed: $loadFailed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class $CoinHistoryStateCopyWith<$Res>  {
  factory $CoinHistoryStateCopyWith(CoinHistoryState value, $Res Function(CoinHistoryState) _then) = _$CoinHistoryStateCopyWithImpl;
@useResult
$Res call({
 List<CoinTransaction> transactions, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool loadFailed, String? errorMessage
});




}
/// @nodoc
class _$CoinHistoryStateCopyWithImpl<$Res>
    implements $CoinHistoryStateCopyWith<$Res> {
  _$CoinHistoryStateCopyWithImpl(this._self, this._then);

  final CoinHistoryState _self;
  final $Res Function(CoinHistoryState) _then;

/// Create a copy of CoinHistoryState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactions = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? loadFailed = null,Object? errorMessage = freezed,}) {
  return _then(_self.copyWith(
transactions: null == transactions ? _self.transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<CoinTransaction>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
as int,hasMore: null == hasMore ? _self.hasMore : hasMore // ignore: cast_nullable_to_non_nullable
as bool,isLoading: null == isLoading ? _self.isLoading : isLoading // ignore: cast_nullable_to_non_nullable
as bool,isLoadingMore: null == isLoadingMore ? _self.isLoadingMore : isLoadingMore // ignore: cast_nullable_to_non_nullable
as bool,loadFailed: null == loadFailed ? _self.loadFailed : loadFailed // ignore: cast_nullable_to_non_nullable
as bool,errorMessage: freezed == errorMessage ? _self.errorMessage : errorMessage // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

}


/// Adds pattern-matching-related methods to [CoinHistoryState].
extension CoinHistoryStatePatterns on CoinHistoryState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CoinHistoryState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CoinHistoryState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CoinHistoryState value)  $default,){
final _that = this;
switch (_that) {
case _CoinHistoryState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CoinHistoryState value)?  $default,){
final _that = this;
switch (_that) {
case _CoinHistoryState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<CoinTransaction> transactions,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CoinHistoryState() when $default != null:
return $default(_that.transactions,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<CoinTransaction> transactions,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)  $default,) {final _that = this;
switch (_that) {
case _CoinHistoryState():
return $default(_that.transactions,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<CoinTransaction> transactions,  int page,  bool hasMore,  bool isLoading,  bool isLoadingMore,  bool loadFailed,  String? errorMessage)?  $default,) {final _that = this;
switch (_that) {
case _CoinHistoryState() when $default != null:
return $default(_that.transactions,_that.page,_that.hasMore,_that.isLoading,_that.isLoadingMore,_that.loadFailed,_that.errorMessage);case _:
  return null;

}
}

}

/// @nodoc


class _CoinHistoryState implements CoinHistoryState {
  const _CoinHistoryState({final  List<CoinTransaction> transactions = const [], this.page = 1, this.hasMore = false, this.isLoading = false, this.isLoadingMore = false, this.loadFailed = false, this.errorMessage}): _transactions = transactions;
  

 final  List<CoinTransaction> _transactions;
@override@JsonKey() List<CoinTransaction> get transactions {
  if (_transactions is EqualUnmodifiableListView) return _transactions;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_transactions);
}

@override@JsonKey() final  int page;
@override@JsonKey() final  bool hasMore;
@override@JsonKey() final  bool isLoading;
@override@JsonKey() final  bool isLoadingMore;
@override@JsonKey() final  bool loadFailed;
@override final  String? errorMessage;

/// Create a copy of CoinHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CoinHistoryStateCopyWith<_CoinHistoryState> get copyWith => __$CoinHistoryStateCopyWithImpl<_CoinHistoryState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CoinHistoryState&&const DeepCollectionEquality().equals(other._transactions, _transactions)&&(identical(other.page, page) || other.page == page)&&(identical(other.hasMore, hasMore) || other.hasMore == hasMore)&&(identical(other.isLoading, isLoading) || other.isLoading == isLoading)&&(identical(other.isLoadingMore, isLoadingMore) || other.isLoadingMore == isLoadingMore)&&(identical(other.loadFailed, loadFailed) || other.loadFailed == loadFailed)&&(identical(other.errorMessage, errorMessage) || other.errorMessage == errorMessage));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_transactions),page,hasMore,isLoading,isLoadingMore,loadFailed,errorMessage);

@override
String toString() {
  return 'CoinHistoryState(transactions: $transactions, page: $page, hasMore: $hasMore, isLoading: $isLoading, isLoadingMore: $isLoadingMore, loadFailed: $loadFailed, errorMessage: $errorMessage)';
}


}

/// @nodoc
abstract mixin class _$CoinHistoryStateCopyWith<$Res> implements $CoinHistoryStateCopyWith<$Res> {
  factory _$CoinHistoryStateCopyWith(_CoinHistoryState value, $Res Function(_CoinHistoryState) _then) = __$CoinHistoryStateCopyWithImpl;
@override @useResult
$Res call({
 List<CoinTransaction> transactions, int page, bool hasMore, bool isLoading, bool isLoadingMore, bool loadFailed, String? errorMessage
});




}
/// @nodoc
class __$CoinHistoryStateCopyWithImpl<$Res>
    implements _$CoinHistoryStateCopyWith<$Res> {
  __$CoinHistoryStateCopyWithImpl(this._self, this._then);

  final _CoinHistoryState _self;
  final $Res Function(_CoinHistoryState) _then;

/// Create a copy of CoinHistoryState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactions = null,Object? page = null,Object? hasMore = null,Object? isLoading = null,Object? isLoadingMore = null,Object? loadFailed = null,Object? errorMessage = freezed,}) {
  return _then(_CoinHistoryState(
transactions: null == transactions ? _self._transactions : transactions // ignore: cast_nullable_to_non_nullable
as List<CoinTransaction>,page: null == page ? _self.page : page // ignore: cast_nullable_to_non_nullable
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

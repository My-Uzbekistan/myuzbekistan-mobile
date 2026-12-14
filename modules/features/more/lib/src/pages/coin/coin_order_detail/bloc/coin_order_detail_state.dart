part of 'coin_order_detail_bloc.dart';

@freezed
abstract class CoinOrderDetailState with _$CoinOrderDetailState {
  const factory CoinOrderDetailState({
    CoinOrder? order,
    @Default(false) bool isLoading,
    @Default(false) bool loadFailed,
    @Default(false) bool notFound,
    String? errorMessage,
  }) = _CoinOrderDetailState;
}

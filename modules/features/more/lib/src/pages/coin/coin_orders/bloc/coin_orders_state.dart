part of 'coin_orders_bloc.dart';

@freezed
abstract class CoinOrdersState with _$CoinOrdersState {
  const factory CoinOrdersState({
    @Default([]) List<CoinOrder> orders,
    @Default(1) int page,
    @Default(false) bool hasMore,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool loadFailed,
    String? errorMessage,
  }) = _CoinOrdersState;
}

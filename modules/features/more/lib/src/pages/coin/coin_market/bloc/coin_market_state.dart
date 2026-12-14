part of 'coin_market_bloc.dart';

@freezed
abstract class CoinMarketState with _$CoinMarketState {
  const factory CoinMarketState({
    @Default([]) List<CoinProduct> products,
    @Default([]) List<CoinPartner> partners,
    @Default(1) int page,
    @Default(false) bool hasMore,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool loadFailed,
    String? errorMessage,
  }) = _CoinMarketState;
}

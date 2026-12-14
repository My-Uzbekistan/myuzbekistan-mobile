part of 'coin_market_bloc.dart';

@freezed
abstract class CoinMarketState with _$CoinMarketState {
  const CoinMarketState._();

  const factory CoinMarketState({
    @Default([]) List<CoinProduct> products,
    CoinProductCategory? category,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _CoinMarketState;

  List<CoinProductCategory> get categories =>
      CoinProductCategory.values
          .where((category) => products.any((e) => e.category == category))
          .toList();

  List<CoinProduct> get visibleProducts =>
      category == null
          ? products
          : products.where((e) => e.category == category).toList();
}

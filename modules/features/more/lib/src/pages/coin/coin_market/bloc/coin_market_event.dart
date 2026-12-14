part of 'coin_market_bloc.dart';

@freezed
abstract class CoinMarketEvent with _$CoinMarketEvent {
  factory CoinMarketEvent.load() = _CoinMarketLoad;

  factory CoinMarketEvent.selectCategory({CoinProductCategory? category}) =
      _CoinMarketSelectCategory;
}

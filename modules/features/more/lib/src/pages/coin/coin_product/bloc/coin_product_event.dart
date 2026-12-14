part of 'coin_product_bloc.dart';

@freezed
abstract class CoinProductEvent with _$CoinProductEvent {
  factory CoinProductEvent.load({
    required int productId,
    @Default(false) bool silent,
  }) = _CoinProductLoad;

  factory CoinProductEvent.syncBalance({required int balance}) =
      _CoinProductSyncBalance;

  factory CoinProductEvent.purchase() = _CoinProductPurchase;
}

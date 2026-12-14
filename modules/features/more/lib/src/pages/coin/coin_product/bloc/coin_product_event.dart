part of 'coin_product_bloc.dart';

@freezed
abstract class CoinProductEvent with _$CoinProductEvent {
  factory CoinProductEvent.load({required int productId}) = _CoinProductLoad;

  factory CoinProductEvent.changeQuantity({required int quantity}) =
      _CoinProductChangeQuantity;

  factory CoinProductEvent.purchase() = _CoinProductPurchase;
}

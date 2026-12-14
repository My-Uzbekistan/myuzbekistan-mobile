part of 'coin_product_bloc.dart';

@freezed
abstract class CoinProductState with _$CoinProductState {
  const CoinProductState._();

  const factory CoinProductState({
    CoinProduct? product,
    @Default(1) int quantity,
    @Default(false) bool isLoading,
    @Default(false) bool loadFailed,
    @Default(false) bool isPurchasing,
    List<CoinCoupon>? purchased,
    CoinPurchaseFailure? failure,
    String? errorMessage,
  }) = _CoinProductState;

  int get total => (product?.price ?? 0) * quantity;

  int get maxQuantity {
    final product = this.product;
    if (product == null || product.available < 1) return 1;
    return product.available < product.maxPerOrder
        ? product.available
        : product.maxPerOrder;
  }
}

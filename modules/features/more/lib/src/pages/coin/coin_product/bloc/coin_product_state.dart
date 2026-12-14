part of 'coin_product_bloc.dart';

@freezed
abstract class CoinProductState with _$CoinProductState {
  const factory CoinProductState({
    CoinProductDetail? product,
    @Default(false) bool isLoading,
    @Default(false) bool loadFailed,
    @Default(false) bool notFound,
    @Default(false) bool isPurchasing,
    String? idempotencyKey,
    CoinPurchase? purchase,
    String? errorMessage,
  }) = _CoinProductState;
}

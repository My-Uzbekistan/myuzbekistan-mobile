part of 'coin_coupons_bloc.dart';

@freezed
abstract class CoinCouponsState with _$CoinCouponsState {
  const CoinCouponsState._();

  const factory CoinCouponsState({
    @Default([]) List<CoinCoupon> coupons,
    @Default(false) bool showArchive,
    @Default(false) bool isLoading,
    String? errorMessage,
  }) = _CoinCouponsState;

  List<CoinCoupon> get visibleCoupons =>
      coupons.where((e) => e.isActive != showArchive).toList();
}

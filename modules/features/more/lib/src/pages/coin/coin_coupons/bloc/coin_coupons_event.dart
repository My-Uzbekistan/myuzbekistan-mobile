part of 'coin_coupons_bloc.dart';

@freezed
abstract class CoinCouponsEvent with _$CoinCouponsEvent {
  factory CoinCouponsEvent.load() = _CoinCouponsLoad;

  factory CoinCouponsEvent.selectArchive({required bool showArchive}) =
      _CoinCouponsSelectArchive;
}

part of 'coin_order_detail_bloc.dart';

@freezed
abstract class CoinOrderDetailEvent with _$CoinOrderDetailEvent {
  factory CoinOrderDetailEvent.load({
    required int orderId,
    CoinOrder? initial,
  }) = _CoinOrderDetailLoad;
}

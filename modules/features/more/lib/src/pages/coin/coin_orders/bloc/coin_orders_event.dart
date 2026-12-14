part of 'coin_orders_bloc.dart';

@freezed
abstract class CoinOrdersEvent with _$CoinOrdersEvent {
  factory CoinOrdersEvent.load() = _CoinOrdersLoad;

  factory CoinOrdersEvent.loadMore() = _CoinOrdersLoadMore;
}

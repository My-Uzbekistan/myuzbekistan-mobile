part of 'coin_history_bloc.dart';

@freezed
abstract class CoinHistoryEvent with _$CoinHistoryEvent {
  factory CoinHistoryEvent.load() = _CoinHistoryLoad;

  factory CoinHistoryEvent.loadMore() = _CoinHistoryLoadMore;
}

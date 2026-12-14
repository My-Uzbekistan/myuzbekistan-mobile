part of 'coin_history_bloc.dart';

@freezed
abstract class CoinHistoryState with _$CoinHistoryState {
  const factory CoinHistoryState({
    @Default([]) List<CoinTransaction> transactions,
    @Default(1) int page,
    @Default(false) bool hasMore,
    @Default(false) bool isLoading,
    @Default(false) bool isLoadingMore,
    @Default(false) bool loadFailed,
    String? errorMessage,
  }) = _CoinHistoryState;
}

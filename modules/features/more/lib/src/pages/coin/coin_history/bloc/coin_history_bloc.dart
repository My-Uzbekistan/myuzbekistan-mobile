import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_history_event.dart';
part 'coin_history_state.dart';
part 'coin_history_bloc.freezed.dart';

@injectable
class CoinHistoryBloc extends Bloc<CoinHistoryEvent, CoinHistoryState> {
  static const int _pageSize = 20;

  final CoinRepository _repository;

  CoinHistoryBloc(this._repository) : super(const CoinHistoryState()) {
    on<_CoinHistoryLoad>(_load);
    on<_CoinHistoryLoadMore>(_loadMore);
  }

  Future<void> _load(
    _CoinHistoryLoad event,
    Emitter<CoinHistoryState> emit,
  ) async {
    if (state.isLoading) return;
    emit(
      state.copyWith(isLoading: true, loadFailed: false, errorMessage: null),
    );
    try {
      final page = await _repository.transactions(page: 1, pageSize: _pageSize);
      emit(
        state.copyWith(
          transactions: page.items,
          page: 1,
          hasMore: page.items.isNotEmpty && page.items.length < page.totalItems,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          loadFailed: state.transactions.isEmpty,
          errorMessage: e.coinErrorMessage ?? "",
        ),
      );
    }
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _loadMore(
    _CoinHistoryLoadMore event,
    Emitter<CoinHistoryState> emit,
  ) async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) return;
    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    try {
      final next = state.page + 1;
      final page = await _repository.transactions(
        page: next,
        pageSize: _pageSize,
      );
      final known = state.transactions.map((e) => e.id).toSet();
      final transactions = [
        ...state.transactions,
        ...page.items.where((e) => !known.contains(e.id)),
      ];
      emit(
        state.copyWith(
          transactions: transactions,
          page: next,
          hasMore:
              page.items.isNotEmpty && transactions.length < page.totalItems,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.coinErrorMessage ?? ""));
    }
    emit(state.copyWith(isLoadingMore: false));
  }
}

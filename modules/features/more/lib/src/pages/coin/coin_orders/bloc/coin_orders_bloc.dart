import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_orders_event.dart';
part 'coin_orders_state.dart';
part 'coin_orders_bloc.freezed.dart';

@injectable
class CoinOrdersBloc extends Bloc<CoinOrdersEvent, CoinOrdersState> {
  static const int _pageSize = 20;

  final CoinRepository _repository;

  CoinOrdersBloc(this._repository) : super(const CoinOrdersState()) {
    on<_CoinOrdersLoad>(_load);
    on<_CoinOrdersLoadMore>(_loadMore);
  }

  Future<void> _load(
    _CoinOrdersLoad event,
    Emitter<CoinOrdersState> emit,
  ) async {
    if (state.isLoading) return;
    emit(
      state.copyWith(isLoading: true, loadFailed: false, errorMessage: null),
    );
    try {
      final page = await _repository.orders(page: 1, pageSize: _pageSize);
      emit(
        state.copyWith(
          orders: page.items,
          page: 1,
          hasMore: page.items.isNotEmpty && page.items.length < page.totalItems,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          loadFailed: state.orders.isEmpty,
          errorMessage: e.coinErrorMessage ?? "",
        ),
      );
    }
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _loadMore(
    _CoinOrdersLoadMore event,
    Emitter<CoinOrdersState> emit,
  ) async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) return;
    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    try {
      final next = state.page + 1;
      final page = await _repository.orders(page: next, pageSize: _pageSize);
      final known = state.orders.map((e) => e.id).toSet();
      final orders = [
        ...state.orders,
        ...page.items.where((e) => !known.contains(e.id)),
      ];
      emit(
        state.copyWith(
          orders: orders,
          page: next,
          hasMore: page.items.isNotEmpty && orders.length < page.totalItems,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.coinErrorMessage ?? ""));
    }
    emit(state.copyWith(isLoadingMore: false));
  }
}

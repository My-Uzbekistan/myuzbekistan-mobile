import 'dart:async';

import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_market_event.dart';
part 'coin_market_state.dart';
part 'coin_market_bloc.freezed.dart';

@injectable
class CoinMarketBloc extends Bloc<CoinMarketEvent, CoinMarketState> {
  static const int _pageSize = 20;

  final CoinRepository _repository;
  final CoinCubit _coinCubit;
  late final StreamSubscription<AppRefreshTopic> _refreshSubscription;

  CoinMarketBloc(this._repository, this._coinCubit, AppRefreshListener refresh)
    : super(const CoinMarketState()) {
    on<_CoinMarketLoad>(_load);
    on<_CoinMarketLoadMore>(_loadMore);
    _refreshSubscription = refresh
        .observe({AppRefreshTopic.rewards})
        .listen((_) => add(CoinMarketEvent.load()));
  }

  @override
  Future<void> close() {
    _refreshSubscription.cancel();
    return super.close();
  }

  Future<void> _load(
    _CoinMarketLoad event,
    Emitter<CoinMarketState> emit,
  ) async {
    if (state.isLoading) return;
    emit(
      state.copyWith(isLoading: true, loadFailed: false, errorMessage: null),
    );
    final balance = _coinCubit.refresh();
    final partners = _repository.partners().then<List<CoinPartner>?>(
      (value) => value,
      onError: (_) => null,
    );
    try {
      final page = await _repository.products(page: 1, pageSize: _pageSize);
      emit(
        state.copyWith(
          products: page.items,
          page: 1,
          hasMore: page.items.isNotEmpty && page.items.length < page.totalItems,
          partners: await partners ?? state.partners,
        ),
      );
    } catch (e) {
      final cached = await partners;
      emit(
        state.copyWith(
          partners: cached ?? state.partners,
          loadFailed: state.products.isEmpty,
          errorMessage: e.coinErrorMessage ?? "",
        ),
      );
    }
    await balance;
    emit(state.copyWith(isLoading: false));
  }

  Future<void> _loadMore(
    _CoinMarketLoadMore event,
    Emitter<CoinMarketState> emit,
  ) async {
    if (!state.hasMore || state.isLoading || state.isLoadingMore) return;
    emit(state.copyWith(isLoadingMore: true, errorMessage: null));
    try {
      final next = state.page + 1;
      final page = await _repository.products(page: next, pageSize: _pageSize);
      final known = state.products.map((e) => e.id).toSet();
      final products = [
        ...state.products,
        ...page.items.where((e) => !known.contains(e.id)),
      ];
      emit(
        state.copyWith(
          products: products,
          page: next,
          hasMore: page.items.isNotEmpty && products.length < page.totalItems,
        ),
      );
    } catch (e) {
      emit(state.copyWith(errorMessage: e.coinErrorMessage ?? ""));
    }
    emit(state.copyWith(isLoadingMore: false));
  }
}

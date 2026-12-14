import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_market_event.dart';
part 'coin_market_state.dart';
part 'coin_market_bloc.freezed.dart';

@injectable
class CoinMarketBloc extends Bloc<CoinMarketEvent, CoinMarketState> {
  final CoinRepository _repository;

  CoinMarketBloc(this._repository) : super(const CoinMarketState()) {
    on<_CoinMarketLoad>(_load);
    on<_CoinMarketSelectCategory>(_selectCategory);
  }

  Future<void> _load(
    _CoinMarketLoad event,
    Emitter<CoinMarketState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final products = await _repository.products();
      emit(state.copyWith(products: products));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
    emit(state.copyWith(isLoading: false));
  }

  void _selectCategory(
    _CoinMarketSelectCategory event,
    Emitter<CoinMarketState> emit,
  ) {
    emit(state.copyWith(category: event.category));
  }
}

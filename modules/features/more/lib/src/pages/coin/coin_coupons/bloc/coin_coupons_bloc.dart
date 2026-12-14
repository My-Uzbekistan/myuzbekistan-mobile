import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_coupons_event.dart';
part 'coin_coupons_state.dart';
part 'coin_coupons_bloc.freezed.dart';

@injectable
class CoinCouponsBloc extends Bloc<CoinCouponsEvent, CoinCouponsState> {
  final CoinRepository _repository;

  CoinCouponsBloc(this._repository) : super(const CoinCouponsState()) {
    on<_CoinCouponsLoad>(_load);
    on<_CoinCouponsSelectArchive>(_selectArchive);
  }

  Future<void> _load(
    _CoinCouponsLoad event,
    Emitter<CoinCouponsState> emit,
  ) async {
    emit(state.copyWith(isLoading: true, errorMessage: null));
    try {
      final coupons = await _repository.coupons();
      emit(state.copyWith(coupons: coupons));
    } catch (e) {
      emit(state.copyWith(errorMessage: e.toString()));
    }
    emit(state.copyWith(isLoading: false));
  }

  void _selectArchive(
    _CoinCouponsSelectArchive event,
    Emitter<CoinCouponsState> emit,
  ) {
    emit(state.copyWith(showArchive: event.showArchive));
  }
}

import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_order_detail_event.dart';
part 'coin_order_detail_state.dart';
part 'coin_order_detail_bloc.freezed.dart';

@injectable
class CoinOrderDetailBloc
    extends Bloc<CoinOrderDetailEvent, CoinOrderDetailState> {
  final CoinRepository _repository;

  CoinOrderDetailBloc(this._repository) : super(const CoinOrderDetailState()) {
    on<_CoinOrderDetailLoad>(_load);
  }

  Future<void> _load(
    _CoinOrderDetailLoad event,
    Emitter<CoinOrderDetailState> emit,
  ) async {
    final initial = event.initial;
    if (initial != null && state.order == null) {
      emit(state.copyWith(order: initial));
    }
    if (event.orderId < 1) {
      emit(state.copyWith(notFound: state.order == null));
      return;
    }
    emit(
      state.copyWith(isLoading: true, loadFailed: false, errorMessage: null),
    );
    try {
      final order = await _repository.order(orderId: event.orderId);
      emit(state.copyWith(order: order, notFound: false));
    } catch (e) {
      final notFound = e.coinErrorCode == CoinErrorCode.orderNotFound;
      emit(
        state.copyWith(
          notFound: notFound,
          loadFailed: !notFound && state.order == null,
          errorMessage: notFound ? null : e.coinErrorMessage ?? "",
        ),
      );
    }
    emit(state.copyWith(isLoading: false));
  }
}

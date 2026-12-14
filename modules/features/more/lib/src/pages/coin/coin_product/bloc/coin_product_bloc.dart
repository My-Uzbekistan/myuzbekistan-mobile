import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_product_event.dart';
part 'coin_product_state.dart';
part 'coin_product_bloc.freezed.dart';

@injectable
class CoinProductBloc extends Bloc<CoinProductEvent, CoinProductState> {
  final CoinRepository _repository;

  CoinProductBloc(this._repository) : super(const CoinProductState()) {
    on<_CoinProductLoad>(_load);
    on<_CoinProductChangeQuantity>(_changeQuantity);
    on<_CoinProductPurchase>(_purchase);
  }

  Future<void> _load(
    _CoinProductLoad event,
    Emitter<CoinProductState> emit,
  ) async {
    emit(
      state.copyWith(isLoading: true, loadFailed: false, errorMessage: null),
    );
    try {
      final product = await _repository.product(productId: event.productId);
      emit(state.copyWith(product: product));
    } catch (e) {
      emit(state.copyWith(loadFailed: true, errorMessage: e.toString()));
    }
    emit(state.copyWith(isLoading: false));
  }

  void _changeQuantity(
    _CoinProductChangeQuantity event,
    Emitter<CoinProductState> emit,
  ) {
    if (state.product == null) return;
    emit(state.copyWith(quantity: event.quantity.clamp(1, state.maxQuantity)));
  }

  Future<void> _purchase(
    _CoinProductPurchase event,
    Emitter<CoinProductState> emit,
  ) async {
    final product = state.product;
    if (product == null || state.isPurchasing) return;

    emit(
      state.copyWith(
        isPurchasing: true,
        errorMessage: null,
        failure: null,
        purchased: null,
      ),
    );
    try {
      final coupons = await _repository.purchase(
        productId: product.id,
        quantity: state.quantity,
      );
      final refreshed = await _repository.product(productId: product.id);
      emit(state.copyWith(purchased: coupons, product: refreshed, quantity: 1));
    } catch (e) {
      final failure = CoinPurchaseFailure.values.firstOrNullWhere(
        (failure) => e is AppException && e.code == failure.name,
      );
      emit(
        failure == null
            ? state.copyWith(errorMessage: e.toString())
            : state.copyWith(failure: failure),
      );
    }
    emit(state.copyWith(isPurchasing: false));
  }
}

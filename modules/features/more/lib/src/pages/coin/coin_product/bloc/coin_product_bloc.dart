import 'dart:async';
import 'dart:math';

import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_product_event.dart';
part 'coin_product_state.dart';
part 'coin_product_bloc.freezed.dart';

@injectable
class CoinProductBloc extends Bloc<CoinProductEvent, CoinProductState> {
  final CoinRepository _repository;
  final CoinCubit _coinCubit;
  final AppRefreshListener _refresh;
  final AppStatusChangeListeners _listeners;
  late final StreamSubscription<CoinState> _balanceSubscription;

  CoinProductBloc(
    this._repository,
    this._coinCubit,
    this._refresh,
    this._listeners,
  ) : super(const CoinProductState()) {
    on<_CoinProductLoad>(_load);
    on<_CoinProductSyncBalance>(_syncBalance);
    on<_CoinProductPurchase>(_purchase);
    _balanceSubscription = _coinCubit.stream
        .where((e) => e.points != null)
        .distinct((a, b) => a.points == b.points)
        .listen((e) => add(CoinProductEvent.syncBalance(balance: e.points!)));
  }

  Future<void> _load(
    _CoinProductLoad event,
    Emitter<CoinProductState> emit,
  ) async {
    if (event.productId < 1) {
      emit(state.copyWith(notFound: true));
      return;
    }
    if (!event.silent) {
      emit(
        state.copyWith(
          isLoading: true,
          loadFailed: false,
          notFound: false,
          errorMessage: null,
        ),
      );
    }
    try {
      final product = await _repository.product(productId: event.productId);
      emit(
        state.copyWith(product: product, notFound: false, loadFailed: false),
      );
    } catch (e) {
      final notFound = e.coinErrorCode == CoinErrorCode.productNotFound;
      emit(
        state.copyWith(
          notFound: notFound,
          loadFailed: !notFound && state.product == null,
          errorMessage:
              event.silent || notFound ? null : e.coinErrorMessage ?? "",
        ),
      );
    }
    emit(state.copyWith(isLoading: false));
  }

  void _syncBalance(
    _CoinProductSyncBalance event,
    Emitter<CoinProductState> emit,
  ) {
    final product = state.product;
    if (product == null || product.balance == event.balance) return;
    emit(state.copyWith(product: product.withBalance(event.balance)));
  }

  Future<void> _purchase(
    _CoinProductPurchase event,
    Emitter<CoinProductState> emit,
  ) async {
    final product = state.product;
    if (product == null || state.isPurchasing || !product.canPurchase) return;

    final key = state.idempotencyKey ?? _newIdempotencyKey();
    emit(
      state.copyWith(
        isPurchasing: true,
        idempotencyKey: key,
        purchase: null,
        errorMessage: null,
      ),
    );
    try {
      final purchase = await _repository.purchase(
        productId: product.id,
        idempotencyKey: key,
      );
      _coinCubit.applyBalance(purchase.balance);
      if (purchase.order.type == CoinProductType.premium) {
        _refresh.notify(AppRefreshTopic.premium);
        _listeners.refreshProfile();
      }
      emit(
        state.copyWith(
          isPurchasing: false,
          idempotencyKey: null,
          purchase: purchase,
          product: product.withBalance(purchase.balance),
        ),
      );
      add(CoinProductEvent.load(productId: product.id, silent: true));
    } catch (e) {
      final code = e.coinErrorCode;
      emit(
        state.copyWith(
          isPurchasing: false,
          idempotencyKey: code == null ? key : null,
          notFound: code == CoinErrorCode.productNotFound,
          errorMessage: e.coinErrorMessage ?? "",
        ),
      );
      if (code != null && code != CoinErrorCode.productNotFound) {
        add(CoinProductEvent.load(productId: product.id, silent: true));
        if (code == CoinErrorCode.insufficientPoints) _coinCubit.refresh();
      }
    }
  }

  String _newIdempotencyKey() {
    final random = Random.secure();
    final bytes = List<int>.generate(16, (_) => random.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40;
    bytes[8] = (bytes[8] & 0x3f) | 0x80;
    final hex = bytes.map((e) => e.toRadixString(16).padLeft(2, "0")).join();
    return [
      hex.substring(0, 8),
      hex.substring(8, 12),
      hex.substring(12, 16),
      hex.substring(16, 20),
      hex.substring(20),
    ].join("-");
  }

  @override
  Future<void> close() {
    _balanceSubscription.cancel();
    return super.close();
  }
}

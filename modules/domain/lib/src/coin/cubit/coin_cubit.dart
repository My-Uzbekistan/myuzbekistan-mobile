import 'dart:async';

import 'package:shared/shared.dart';

import '../../listeners/app_refresh_listener.dart';
import '../../listeners/app_refresh_topic.dart';
import '../../listeners/app_status_change_listeners.dart';
import '../../local/security_storage.dart';
import '../extensions/coin_error_extension.dart';
import '../models/coin_balance.dart';
import '../repository/coin_repository.dart';

part 'coin_state.dart';
part 'coin_cubit.freezed.dart';

@lazySingleton
class CoinCubit extends Cubit<CoinState> {
  final CoinRepository _repository;
  final SecurityStorage _securityStorage;
  final AppRefreshListener _refresh;

  late final StreamSubscription<void> _disabledSubscription;
  late final StreamSubscription<void> _sessionSubscription;
  late final StreamSubscription<void> _topicSubscription;
  Future<void>? _loading;

  CoinCubit(
    this._repository,
    this._securityStorage,
    this._refresh,
    AppStatusChangeListeners listeners,
  ) : super(const CoinState()) {
    _disabledSubscription = _repository.watchDisabled().listen(
      (_) => _emit(const CoinState()),
    );
    _sessionSubscription = listeners.refreshListener.listen((_) => refresh());
    _topicSubscription = _refresh
        .observe({AppRefreshTopic.rewards})
        .listen((_) => refresh());
  }

  Future<void> refresh() {
    return _loading ??= _load().whenComplete(() => _loading = null);
  }

  void applyBalance(int balance) {
    final current = state.balance;
    if (current != null) {
      _emit(state.copyWith(balance: current.copyWith(balance: balance)));
    }
    _refresh.notify(AppRefreshTopic.rewards);
  }

  Future<void> _load() async {
    _emit(state.copyWith(isLoading: true));
    try {
      final enabled = await _repository.enabled();
      if (!enabled) {
        _emit(const CoinState());
        return;
      }
      final isAuthorized = _securityStorage.getUserModel() != null;
      final balance = isAuthorized ? await _repository.balance() : null;
      _emit(CoinState(enabled: true, balance: balance));
    } catch (e) {
      _emit(
        state.copyWith(
          isLoading: false,
          balance: e.isUnauthorized ? null : state.balance,
        ),
      );
    }
  }

  void _emit(CoinState state) {
    if (!isClosed) emit(state);
  }

  @override
  Future<void> close() {
    _disabledSubscription.cancel();
    _sessionSubscription.cancel();
    _topicSubscription.cancel();
    return super.close();
  }
}

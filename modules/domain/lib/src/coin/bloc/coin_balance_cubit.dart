import 'dart:async';

import 'package:shared/shared.dart';

import '../repository/coin_repository.dart';

@lazySingleton
class CoinBalanceCubit extends Cubit<int> {
  final CoinRepository _repository;
  late final StreamSubscription<int> _subscription;

  CoinBalanceCubit(this._repository) : super(_repository.balance) {
    _subscription = _repository.watchBalance().listen(emit);
  }

  @override
  Future<void> close() {
    _subscription.cancel();
    return super.close();
  }
}

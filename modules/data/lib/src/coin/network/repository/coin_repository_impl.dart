import 'package:data/src/coin/network/api/coin_api_service.dart';
import 'package:data/src/utils/generic/generics.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

@LazySingleton(as: CoinRepository)
class CoinRepositoryImpl extends CoinRepository {
  final CoinApiService service;
  final PublishSubject<void> _disabled = PublishSubject();

  CoinRepositoryImpl(this.service);

  @override
  Stream<void> watchDisabled() => _disabled.stream;

  @override
  Future<bool> enabled() => _guard(service.status().call((e) => e.enabled));

  @override
  Future<CoinBalance> balance() =>
      _guard(service.balance().call((e) => e.toDomain()));

  @override
  Future<CoinPage<CoinTransaction>> transactions({
    required int page,
    required int pageSize,
  }) => _guard(
    service
        .transactions(page: page, pageSize: pageSize)
        .call((e) => e.toDomain()),
  );

  @override
  Future<List<CoinPartner>> partners() => _guard(
    service.partners().call((items) => items.map((e) => e.toDomain()).toList()),
  );

  @override
  Future<CoinPage<CoinProduct>> products({
    required int page,
    required int pageSize,
  }) => _guard(
    service.products(page: page, pageSize: pageSize).call((e) => e.toDomain()),
  );

  @override
  Future<CoinProductDetail> product({required int productId}) =>
      _guard(service.product(productId: productId).call((e) => e.toDomain()));

  @override
  Future<CoinPurchase> purchase({
    required int productId,
    required String idempotencyKey,
  }) => _guard(
    service
        .purchase(productId: productId, idempotencyKey: idempotencyKey)
        .call((e) => e.toDomain()),
  );

  @override
  Future<CoinPage<CoinOrder>> orders({
    required int page,
    required int pageSize,
  }) => _guard(
    service.orders(page: page, pageSize: pageSize).call((e) => e.toDomain()),
  );

  @override
  Future<CoinOrder> order({required int orderId}) =>
      _guard(service.order(orderId: orderId).call((e) => e.toDomain()));

  Future<T> _guard<T>(Future<T> request) async {
    try {
      return await request;
    } catch (e) {
      if (e.coinErrorCode == CoinErrorCode.rewardsDisabled) {
        _disabled.add(null);
      }
      rethrow;
    }
  }
}

import '../models/coin_balance.dart';
import '../models/coin_order.dart';
import '../models/coin_page.dart';
import '../models/coin_partner.dart';
import '../models/coin_product.dart';
import '../models/coin_product_detail.dart';
import '../models/coin_purchase.dart';
import '../models/coin_transaction.dart';

abstract class CoinRepository {
  Stream<void> watchDisabled();

  Future<bool> enabled();

  Future<CoinBalance> balance();

  Future<CoinPage<CoinTransaction>> transactions({
    required int page,
    required int pageSize,
  });

  Future<List<CoinPartner>> partners();

  Future<CoinPage<CoinProduct>> products({
    required int page,
    required int pageSize,
  });

  Future<CoinProductDetail> product({required int productId});

  Future<CoinPurchase> purchase({
    required int productId,
    required String idempotencyKey,
  });

  Future<CoinPage<CoinOrder>> orders({
    required int page,
    required int pageSize,
  });

  Future<CoinOrder> order({required int orderId});
}

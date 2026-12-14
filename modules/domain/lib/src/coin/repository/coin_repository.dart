import '../models/coin_coupon.dart';
import '../models/coin_product.dart';

abstract class CoinRepository {
  int get balance;

  Stream<int> watchBalance();

  Future<List<CoinProduct>> products();

  Future<CoinProduct> product({required int productId});

  Future<List<CoinCoupon>> purchase({
    required int productId,
    required int quantity,
  });

  Future<List<CoinCoupon>> coupons();
}

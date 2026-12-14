import 'dart:math';

import 'package:data/src/coin/source/coin_static_source.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

@LazySingleton(as: CoinRepository)
class CoinRepositoryImpl extends CoinRepository {
  static const Duration _latency = Duration(milliseconds: 450);

  final BehaviorSubject<int> _balance = BehaviorSubject.seeded(
    CoinStaticSource.initialBalance,
  );
  final Map<int, int> _stock = {
    for (final product in CoinStaticSource.products)
      product.id: product.available,
  };
  final List<CoinCoupon> _coupons = CoinStaticSource.initialCoupons();
  final Random _random = Random();

  @override
  int get balance => _balance.value;

  @override
  Stream<int> watchBalance() => _balance.stream.distinct();

  @override
  Future<List<CoinProduct>> products() async {
    await Future.delayed(_latency);
    return CoinStaticSource.products.map(_withStock).toList();
  }

  @override
  Future<CoinProduct> product({required int productId}) async {
    await Future.delayed(_latency);
    return _withStock(_find(productId));
  }

  @override
  Future<List<CoinCoupon>> purchase({
    required int productId,
    required int quantity,
  }) async {
    await Future.delayed(_latency * 2);
    final product = _withStock(_find(productId));
    final total = product.price * quantity;

    if (quantity < 1 || quantity > product.available) {
      throw AppException(code: CoinPurchaseFailure.outOfStock.name);
    }
    if (total > _balance.value) {
      throw AppException(code: CoinPurchaseFailure.insufficientBalance.name);
    }

    final now = DateTime.now();
    final purchased = List.generate(
      quantity,
      (index) => CoinCoupon(
        id: now.microsecondsSinceEpoch + index,
        productId: product.id,
        title: product.title,
        body: product.description,
        image: product.image,
        partner: product.partner,
        partnerLogo: product.partnerLogo,
        promoCode: _promoCode(product.partner),
        price: product.price,
        purchasedAt: now,
        expiresAt: now.add(Duration(days: product.validityDays)),
        status: CoinCouponStatus.active,
      ),
    );

    _stock[product.id] = product.available - quantity;
    _coupons.insertAll(0, purchased);
    _balance.add(_balance.value - total);
    return purchased;
  }

  @override
  Future<List<CoinCoupon>> coupons() async {
    await Future.delayed(_latency);
    return List.unmodifiable(_coupons);
  }

  CoinProduct _find(int productId) {
    final product = CoinStaticSource.products.firstOrNullWhere(
      (e) => e.id == productId,
    );
    if (product == null) {
      throw AppException(statusCode: "404");
    }
    return product;
  }

  CoinProduct _withStock(CoinProduct product) => CoinProduct(
    id: product.id,
    title: product.title,
    partner: product.partner,
    image: product.image,
    partnerLogo: product.partnerLogo,
    price: product.price,
    oldPrice: product.oldPrice,
    category: product.category,
    description: product.description,
    terms: product.terms,
    validityDays: product.validityDays,
    available: _stock[product.id] ?? product.available,
    maxPerOrder: product.maxPerOrder,
  );

  String _promoCode(String partner) {
    const alphabet = "ABCDEFGHJKLMNPQRSTUVWXYZ23456789";
    String chunk() => List.generate(
      4,
      (_) => alphabet[_random.nextInt(alphabet.length)],
    ).join();
    final prefix = partner.replaceAll(RegExp(r"[^A-Za-z]"), "").toUpperCase();
    final head = prefix.isEmpty
        ? "MYUZ"
        : prefix.substring(0, min(4, prefix.length));
    return "$head-${chunk()}-${chunk()}";
  }
}

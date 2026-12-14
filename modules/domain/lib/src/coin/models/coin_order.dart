import 'coin_order_status.dart';
import 'coin_product_type.dart';

class CoinOrder {
  final int id;
  final int productId;
  final String title;
  final String? image;
  final CoinProductType type;
  final int price;
  final String? code;
  final DateTime? expiresAt;
  final DateTime? premiumUntil;
  final CoinOrderStatus status;
  final DateTime createdAt;

  const CoinOrder({
    required this.id,
    required this.productId,
    required this.title,
    required this.type,
    required this.price,
    required this.status,
    required this.createdAt,
    this.image,
    this.code,
    this.expiresAt,
    this.premiumUntil,
  });

  bool get isActive => status == CoinOrderStatus.active;
}

import 'coin_coupon_status.dart';

class CoinCoupon {
  final int id;
  final int productId;
  final String title;
  final String body;
  final String image;
  final String partner;
  final String partnerLogo;
  final String promoCode;
  final String? activationUrl;
  final int price;
  final DateTime purchasedAt;
  final DateTime expiresAt;
  final CoinCouponStatus status;

  const CoinCoupon({
    required this.id,
    required this.productId,
    required this.title,
    required this.body,
    required this.image,
    required this.partner,
    required this.partnerLogo,
    required this.promoCode,
    required this.price,
    required this.purchasedAt,
    required this.expiresAt,
    required this.status,
    this.activationUrl,
  });

  bool get isActive => status == CoinCouponStatus.active;
}

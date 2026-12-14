import 'coin_product_category.dart';

class CoinProduct {
  final int id;
  final String title;
  final String partner;
  final String image;
  final String partnerLogo;
  final int price;
  final int? oldPrice;
  final CoinProductCategory category;
  final String description;
  final List<String> terms;
  final int validityDays;
  final int available;
  final int maxPerOrder;

  const CoinProduct({
    required this.id,
    required this.title,
    required this.partner,
    required this.image,
    required this.partnerLogo,
    required this.price,
    required this.category,
    required this.description,
    required this.terms,
    required this.validityDays,
    required this.available,
    required this.maxPerOrder,
    this.oldPrice,
  });

  bool get isAvailable => available > 0;

  int get discountPercent {
    final old = oldPrice;
    if (old == null || old <= price) return 0;
    return ((old - price) * 100 / old).round();
  }
}

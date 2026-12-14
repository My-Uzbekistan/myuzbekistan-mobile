import 'coin_product_type.dart';
import 'coin_unavailable_reason.dart';

class CoinProductDetail {
  final int id;
  final String title;
  final String? description;
  final String? image;
  final int price;
  final CoinProductType type;
  final int? premiumDays;
  final int? couponValidDays;
  final bool available;
  final CoinUnavailableReason? unavailableReason;
  final bool canAfford;
  final int balance;

  const CoinProductDetail({
    required this.id,
    required this.title,
    required this.price,
    required this.type,
    required this.available,
    required this.canAfford,
    required this.balance,
    this.description,
    this.image,
    this.premiumDays,
    this.couponValidDays,
    this.unavailableReason,
  });

  int get shortage => price > balance ? price - balance : 0;

  bool get canPurchase => available && canAfford;

  CoinProductDetail withBalance(int balance) => CoinProductDetail(
    id: id,
    title: title,
    description: description,
    image: image,
    price: price,
    type: type,
    premiumDays: premiumDays,
    couponValidDays: couponValidDays,
    available: available,
    unavailableReason: unavailableReason,
    canAfford: balance >= price,
    balance: balance,
  );
}

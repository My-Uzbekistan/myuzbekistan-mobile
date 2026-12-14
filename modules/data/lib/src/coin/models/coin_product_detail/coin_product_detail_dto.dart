import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_product_detail_dto.g.dart';

@JsonSerializable()
class CoinProductDetailDto {
  final int id;
  final String? title;
  final String? description;
  final String? image;
  final int price;
  final String? type;
  final int? premiumDays;
  final int? couponValidDays;
  final bool? available;
  final String? unavailableReason;
  final bool? canAfford;
  final int? balance;

  CoinProductDetailDto({
    required this.id,
    required this.price,
    this.title,
    this.description,
    this.image,
    this.type,
    this.premiumDays,
    this.couponValidDays,
    this.available,
    this.unavailableReason,
    this.canAfford,
    this.balance,
  });

  factory CoinProductDetailDto.fromJson(Map<String, dynamic> json) =>
      _$CoinProductDetailDtoFromJson(json);

  CoinProductDetail toDomain() => CoinProductDetail(
    id: id,
    title: title ?? "",
    description: description?.trim().isEmpty == true ? null : description,
    image: image,
    price: price,
    type: CoinProductType.values.firstWhere(
      (e) => e.name == type,
      orElse: () => CoinProductType.coupon,
    ),
    premiumDays: premiumDays,
    couponValidDays: couponValidDays,
    available: available ?? false,
    unavailableReason: CoinUnavailableReason.values.firstOrNullWhere(
      (e) => e.value == unavailableReason,
    ),
    canAfford: canAfford ?? false,
    balance: balance ?? 0,
  );
}

import 'package:data/src/utils/convertors/tashkent_date_time_converter.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_order_dto.g.dart';

@JsonSerializable()
class CoinOrderDto {
  final int id;
  final int? productId;
  final String? title;
  final String? image;
  final String? type;
  final int? price;
  final String? code;
  @TashkentDateTimeConverter()
  final DateTime? expiresAt;
  @TashkentDateTimeConverter()
  final DateTime? premiumUntil;
  final String? status;
  @TashkentDateTimeConverter()
  final DateTime? createdAt;

  CoinOrderDto({
    required this.id,
    this.productId,
    this.title,
    this.image,
    this.type,
    this.price,
    this.code,
    this.expiresAt,
    this.premiumUntil,
    this.status,
    this.createdAt,
  });

  factory CoinOrderDto.fromJson(Map<String, dynamic> json) =>
      _$CoinOrderDtoFromJson(json);

  CoinOrder toDomain() => CoinOrder(
    id: id,
    productId: productId ?? 0,
    title: title ?? "",
    image: image,
    type: CoinProductType.values.firstWhere(
      (e) => e.name == type,
      orElse: () => CoinProductType.coupon,
    ),
    price: price ?? 0,
    code: code,
    expiresAt: expiresAt,
    premiumUntil: premiumUntil,
    status: CoinOrderStatus.values.firstWhere(
      (e) => e.name == status,
      orElse: () => CoinOrderStatus.active,
    ),
    createdAt: createdAt ?? DateTime.now(),
  );
}

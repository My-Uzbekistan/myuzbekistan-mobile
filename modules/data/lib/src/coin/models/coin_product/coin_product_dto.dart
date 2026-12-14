import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_product_dto.g.dart';

@JsonSerializable()
class CoinProductDto {
  final int id;
  final String? title;
  final String? image;
  final int price;
  final bool? available;

  CoinProductDto({
    required this.id,
    required this.price,
    this.title,
    this.image,
    this.available,
  });

  factory CoinProductDto.fromJson(Map<String, dynamic> json) =>
      _$CoinProductDtoFromJson(json);

  CoinProduct toDomain() => CoinProduct(
    id: id,
    title: title ?? "",
    image: image,
    price: price,
    available: available ?? false,
  );
}

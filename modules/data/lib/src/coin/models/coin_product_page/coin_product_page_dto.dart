import 'package:data/src/coin/models/coin_product/coin_product_dto.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_product_page_dto.g.dart';

@JsonSerializable()
class CoinProductPageDto {
  final List<CoinProductDto>? items;
  final int? totalItems;

  CoinProductPageDto({this.items, this.totalItems});

  factory CoinProductPageDto.fromJson(Map<String, dynamic> json) =>
      _$CoinProductPageDtoFromJson(json);

  CoinPage<CoinProduct> toDomain() => CoinPage(
    items: items?.map((e) => e.toDomain()).toList() ?? const [],
    totalItems: totalItems ?? 0,
  );
}

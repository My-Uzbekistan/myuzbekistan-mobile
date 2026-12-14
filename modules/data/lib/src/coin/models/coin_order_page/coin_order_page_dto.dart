import 'package:data/src/coin/models/coin_order/coin_order_dto.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_order_page_dto.g.dart';

@JsonSerializable()
class CoinOrderPageDto {
  final List<CoinOrderDto>? items;
  final int? totalItems;

  CoinOrderPageDto({this.items, this.totalItems});

  factory CoinOrderPageDto.fromJson(Map<String, dynamic> json) =>
      _$CoinOrderPageDtoFromJson(json);

  CoinPage<CoinOrder> toDomain() => CoinPage(
    items: items?.map((e) => e.toDomain()).toList() ?? const [],
    totalItems: totalItems ?? 0,
  );
}

import 'package:data/src/coin/models/coin_transaction/coin_transaction_dto.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_transaction_page_dto.g.dart';

@JsonSerializable()
class CoinTransactionPageDto {
  final List<CoinTransactionDto>? items;
  final int? totalItems;

  CoinTransactionPageDto({this.items, this.totalItems});

  factory CoinTransactionPageDto.fromJson(Map<String, dynamic> json) =>
      _$CoinTransactionPageDtoFromJson(json);

  CoinPage<CoinTransaction> toDomain() => CoinPage(
    items: items?.map((e) => e.toDomain()).toList() ?? const [],
    totalItems: totalItems ?? 0,
  );
}

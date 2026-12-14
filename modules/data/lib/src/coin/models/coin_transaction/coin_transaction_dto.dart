import 'package:data/src/utils/convertors/tashkent_date_time_converter.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_transaction_dto.g.dart';

@JsonSerializable()
class CoinTransactionDto {
  final int id;
  final int points;
  final String? type;
  final String? title;
  final String? description;
  @TashkentDateTimeConverter()
  final DateTime? createdAt;

  CoinTransactionDto({
    required this.id,
    required this.points,
    this.type,
    this.title,
    this.description,
    this.createdAt,
  });

  factory CoinTransactionDto.fromJson(Map<String, dynamic> json) =>
      _$CoinTransactionDtoFromJson(json);

  CoinTransaction toDomain() => CoinTransaction(
    id: id,
    points: points,
    type: CoinTransactionType.values.firstWhere(
      (e) => e.value == type,
      orElse: () => CoinTransactionType.adjustment,
    ),
    title: title ?? "",
    description: description?.trim().isEmpty == true ? null : description,
    createdAt: createdAt ?? DateTime.now(),
  );
}

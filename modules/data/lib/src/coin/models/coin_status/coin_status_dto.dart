import 'package:shared/shared.dart';

part 'coin_status_dto.g.dart';

@JsonSerializable()
class CoinStatusDto {
  final bool enabled;

  CoinStatusDto({required this.enabled});

  factory CoinStatusDto.fromJson(Map<String, dynamic> json) =>
      _$CoinStatusDtoFromJson(json);
}

import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_partner_dto.g.dart';

@JsonSerializable()
class CoinPartnerDto {
  final int merchantId;
  final String? name;
  final String? logo;
  final int? stepAmount;
  final int? pointsPerStep;
  final int? minAmount;
  final String? rate;

  CoinPartnerDto({
    required this.merchantId,
    this.name,
    this.logo,
    this.stepAmount,
    this.pointsPerStep,
    this.minAmount,
    this.rate,
  });

  factory CoinPartnerDto.fromJson(Map<String, dynamic> json) =>
      _$CoinPartnerDtoFromJson(json);

  CoinPartner toDomain() => CoinPartner(
    merchantId: merchantId,
    name: name ?? "",
    logo: logo,
    stepAmount: stepAmount ?? 0,
    pointsPerStep: pointsPerStep ?? 0,
    minAmount: minAmount,
    rate: rate ?? "",
  );
}

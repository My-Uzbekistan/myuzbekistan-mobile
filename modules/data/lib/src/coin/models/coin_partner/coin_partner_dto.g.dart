// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_partner_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinPartnerDto _$CoinPartnerDtoFromJson(Map<String, dynamic> json) =>
    CoinPartnerDto(
      merchantId: (json['merchantId'] as num).toInt(),
      name: json['name'] as String?,
      logo: json['logo'] as String?,
      stepAmount: (json['stepAmount'] as num?)?.toInt(),
      pointsPerStep: (json['pointsPerStep'] as num?)?.toInt(),
      minAmount: (json['minAmount'] as num?)?.toInt(),
      rate: json['rate'] as String?,
    );

Map<String, dynamic> _$CoinPartnerDtoToJson(CoinPartnerDto instance) =>
    <String, dynamic>{
      'merchantId': instance.merchantId,
      'name': instance.name,
      'logo': instance.logo,
      'stepAmount': instance.stepAmount,
      'pointsPerStep': instance.pointsPerStep,
      'minAmount': instance.minAmount,
      'rate': instance.rate,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_purchase_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinPurchaseDto _$CoinPurchaseDtoFromJson(Map<String, dynamic> json) =>
    CoinPurchaseDto(
      order: CoinOrderDto.fromJson(json['order'] as Map<String, dynamic>),
      balance: (json['balance'] as num).toInt(),
    );

Map<String, dynamic> _$CoinPurchaseDtoToJson(CoinPurchaseDto instance) =>
    <String, dynamic>{'order': instance.order, 'balance': instance.balance};

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_balance_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinBalanceDto _$CoinBalanceDtoFromJson(Map<String, dynamic> json) =>
    CoinBalanceDto(
      balance: (json['balance'] as num).toInt(),
      totalEarned: (json['totalEarned'] as num?)?.toInt(),
      totalSpent: (json['totalSpent'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CoinBalanceDtoToJson(CoinBalanceDto instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'totalEarned': instance.totalEarned,
      'totalSpent': instance.totalSpent,
    };

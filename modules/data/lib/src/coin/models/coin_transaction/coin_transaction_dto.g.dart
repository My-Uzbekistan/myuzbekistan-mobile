// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_transaction_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinTransactionDto _$CoinTransactionDtoFromJson(Map<String, dynamic> json) =>
    CoinTransactionDto(
      id: (json['id'] as num).toInt(),
      points: (json['points'] as num).toInt(),
      type: json['type'] as String?,
      title: json['title'] as String?,
      description: json['description'] as String?,
      createdAt: const TashkentDateTimeConverter().fromJson(
        json['createdAt'] as String?,
      ),
    );

Map<String, dynamic> _$CoinTransactionDtoToJson(CoinTransactionDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'points': instance.points,
      'type': instance.type,
      'title': instance.title,
      'description': instance.description,
      'createdAt': const TashkentDateTimeConverter().toJson(instance.createdAt),
    };

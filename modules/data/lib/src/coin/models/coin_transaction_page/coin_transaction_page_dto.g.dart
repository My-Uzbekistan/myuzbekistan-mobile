// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_transaction_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinTransactionPageDto _$CoinTransactionPageDtoFromJson(
  Map<String, dynamic> json,
) => CoinTransactionPageDto(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => CoinTransactionDto.fromJson(e as Map<String, dynamic>))
      .toList(),
  totalItems: (json['totalItems'] as num?)?.toInt(),
);

Map<String, dynamic> _$CoinTransactionPageDtoToJson(
  CoinTransactionPageDto instance,
) => <String, dynamic>{
  'items': instance.items,
  'totalItems': instance.totalItems,
};

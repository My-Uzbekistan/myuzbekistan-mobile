// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_order_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinOrderPageDto _$CoinOrderPageDtoFromJson(Map<String, dynamic> json) =>
    CoinOrderPageDto(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CoinOrderDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalItems: (json['totalItems'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CoinOrderPageDtoToJson(CoinOrderPageDto instance) =>
    <String, dynamic>{
      'items': instance.items,
      'totalItems': instance.totalItems,
    };

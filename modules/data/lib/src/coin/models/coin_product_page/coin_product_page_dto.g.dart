// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_product_page_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinProductPageDto _$CoinProductPageDtoFromJson(Map<String, dynamic> json) =>
    CoinProductPageDto(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CoinProductDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      totalItems: (json['totalItems'] as num?)?.toInt(),
    );

Map<String, dynamic> _$CoinProductPageDtoToJson(CoinProductPageDto instance) =>
    <String, dynamic>{
      'items': instance.items,
      'totalItems': instance.totalItems,
    };

// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_product_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinProductDto _$CoinProductDtoFromJson(Map<String, dynamic> json) =>
    CoinProductDto(
      id: (json['id'] as num).toInt(),
      price: (json['price'] as num).toInt(),
      title: json['title'] as String?,
      image: json['image'] as String?,
      available: json['available'] as bool?,
    );

Map<String, dynamic> _$CoinProductDtoToJson(CoinProductDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'image': instance.image,
      'price': instance.price,
      'available': instance.available,
    };

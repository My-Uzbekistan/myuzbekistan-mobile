// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_product_detail_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinProductDetailDto _$CoinProductDetailDtoFromJson(
  Map<String, dynamic> json,
) => CoinProductDetailDto(
  id: (json['id'] as num).toInt(),
  price: (json['price'] as num).toInt(),
  title: json['title'] as String?,
  description: json['description'] as String?,
  image: json['image'] as String?,
  type: json['type'] as String?,
  premiumDays: (json['premiumDays'] as num?)?.toInt(),
  couponValidDays: (json['couponValidDays'] as num?)?.toInt(),
  available: json['available'] as bool?,
  unavailableReason: json['unavailableReason'] as String?,
  canAfford: json['canAfford'] as bool?,
  balance: (json['balance'] as num?)?.toInt(),
);

Map<String, dynamic> _$CoinProductDetailDtoToJson(
  CoinProductDetailDto instance,
) => <String, dynamic>{
  'id': instance.id,
  'title': instance.title,
  'description': instance.description,
  'image': instance.image,
  'price': instance.price,
  'type': instance.type,
  'premiumDays': instance.premiumDays,
  'couponValidDays': instance.couponValidDays,
  'available': instance.available,
  'unavailableReason': instance.unavailableReason,
  'canAfford': instance.canAfford,
  'balance': instance.balance,
};

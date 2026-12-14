// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'coin_order_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CoinOrderDto _$CoinOrderDtoFromJson(Map<String, dynamic> json) => CoinOrderDto(
  id: (json['id'] as num).toInt(),
  productId: (json['productId'] as num?)?.toInt(),
  title: json['title'] as String?,
  image: json['image'] as String?,
  type: json['type'] as String?,
  price: (json['price'] as num?)?.toInt(),
  code: json['code'] as String?,
  expiresAt: const TashkentDateTimeConverter().fromJson(
    json['expiresAt'] as String?,
  ),
  premiumUntil: const TashkentDateTimeConverter().fromJson(
    json['premiumUntil'] as String?,
  ),
  status: json['status'] as String?,
  createdAt: const TashkentDateTimeConverter().fromJson(
    json['createdAt'] as String?,
  ),
);

Map<String, dynamic> _$CoinOrderDtoToJson(CoinOrderDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'productId': instance.productId,
      'title': instance.title,
      'image': instance.image,
      'type': instance.type,
      'price': instance.price,
      'code': instance.code,
      'expiresAt': const TashkentDateTimeConverter().toJson(instance.expiresAt),
      'premiumUntil': const TashkentDateTimeConverter().toJson(
        instance.premiumUntil,
      ),
      'status': instance.status,
      'createdAt': const TashkentDateTimeConverter().toJson(instance.createdAt),
    };

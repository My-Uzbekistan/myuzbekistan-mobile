import 'package:data/src/coin/models/coin_order/coin_order_dto.dart';
import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_purchase_dto.g.dart';

@JsonSerializable()
class CoinPurchaseDto {
  final CoinOrderDto order;
  final int balance;

  CoinPurchaseDto({required this.order, required this.balance});

  factory CoinPurchaseDto.fromJson(Map<String, dynamic> json) =>
      _$CoinPurchaseDtoFromJson(json);

  CoinPurchase toDomain() =>
      CoinPurchase(order: order.toDomain(), balance: balance);
}

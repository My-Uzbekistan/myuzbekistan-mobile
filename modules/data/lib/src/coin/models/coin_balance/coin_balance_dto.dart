import 'package:domain/domain.dart';
import 'package:shared/shared.dart';

part 'coin_balance_dto.g.dart';

@JsonSerializable()
class CoinBalanceDto {
  final int balance;
  final int? totalEarned;
  final int? totalSpent;

  CoinBalanceDto({required this.balance, this.totalEarned, this.totalSpent});

  factory CoinBalanceDto.fromJson(Map<String, dynamic> json) =>
      _$CoinBalanceDtoFromJson(json);

  CoinBalance toDomain() => CoinBalance(
    balance: balance,
    totalEarned: totalEarned ?? 0,
    totalSpent: totalSpent ?? 0,
  );
}

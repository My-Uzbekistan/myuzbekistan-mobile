import 'coin_transaction_type.dart';

class CoinTransaction {
  final int id;
  final int points;
  final CoinTransactionType type;
  final String title;
  final String? description;
  final DateTime createdAt;

  const CoinTransaction({
    required this.id,
    required this.points,
    required this.type,
    required this.title,
    required this.createdAt,
    this.description,
  });

  bool get isIncome => points >= 0;
}

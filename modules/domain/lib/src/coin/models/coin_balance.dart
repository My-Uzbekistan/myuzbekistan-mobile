class CoinBalance {
  final int balance;
  final int totalEarned;
  final int totalSpent;

  const CoinBalance({
    required this.balance,
    required this.totalEarned,
    required this.totalSpent,
  });

  CoinBalance copyWith({int? balance}) => CoinBalance(
    balance: balance ?? this.balance,
    totalEarned: totalEarned,
    totalSpent: totalSpent,
  );
}

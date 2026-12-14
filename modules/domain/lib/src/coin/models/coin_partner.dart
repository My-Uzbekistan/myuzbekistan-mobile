class CoinPartner {
  final int merchantId;
  final String name;
  final String? logo;
  final int stepAmount;
  final int pointsPerStep;
  final int? minAmount;
  final String rate;

  const CoinPartner({
    required this.merchantId,
    required this.name,
    required this.stepAmount,
    required this.pointsPerStep,
    required this.rate,
    this.logo,
    this.minAmount,
  });
}

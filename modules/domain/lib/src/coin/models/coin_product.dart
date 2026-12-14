class CoinProduct {
  final int id;
  final String title;
  final String? image;
  final int price;
  final bool available;

  const CoinProduct({
    required this.id,
    required this.title,
    required this.price,
    required this.available,
    this.image,
  });
}

enum CoinUnavailableReason {
  outOfStock("out_of_stock"),
  limitReached("limit_reached");

  final String value;

  const CoinUnavailableReason(this.value);
}

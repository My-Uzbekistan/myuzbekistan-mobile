enum CoinErrorCode {
  rewardsDisabled("rewards_disabled"),
  productNotFound("product_not_found"),
  orderNotFound("order_not_found"),
  insufficientPoints("insufficient_points"),
  outOfStock("out_of_stock"),
  limitReached("limit_reached"),
  productUnavailable("product_unavailable");

  final String value;

  const CoinErrorCode(this.value);
}

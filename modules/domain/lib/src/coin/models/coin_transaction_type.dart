enum CoinTransactionType {
  earn("earn"),
  spend("spend"),
  earnReversal("earn_reversal"),
  refund("refund"),
  adjustment("adjustment");

  final String value;

  const CoinTransactionType(this.value);
}

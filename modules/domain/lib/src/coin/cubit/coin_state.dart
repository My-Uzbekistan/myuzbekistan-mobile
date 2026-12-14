part of 'coin_cubit.dart';

@freezed
abstract class CoinState with _$CoinState {
  const CoinState._();

  const factory CoinState({
    @Default(false) bool enabled,
    @Default(false) bool isLoading,
    CoinBalance? balance,
  }) = _CoinState;

  int? get points => balance?.balance;
}

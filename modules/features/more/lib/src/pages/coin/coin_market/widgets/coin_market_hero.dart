import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinMarketHero extends StatelessWidget {
  final int balance;
  final VoidCallback onCouponsTap;

  const CoinMarketHero({
    super.key,
    required this.balance,
    required this.onCouponsTap,
  });

  @override
  Widget build(BuildContext context) {
    final white = context.appColors.static.white;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: context.appColors.accent.coinSurface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: white.withValues(alpha: 0.08), width: 2),
      ),
      child: Stack(
        children: [
          const Positioned.fill(child: CoinGlowBackground()),
          const Positioned(right: -22, top: -18, child: CoinIcon(size: 104)),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  context.localization.coinYourBalance,
                ).bodySm(color: white.withValues(alpha: 0.7)),
                const SizedBox(height: 6),
                Row(
                  spacing: 8,
                  children: [
                    const CoinIcon(size: 32, animated: true),
                    Flexible(
                      child: CoinAmountText(
                        amount: balance,
                        style: CustomTypography.H1.copyWith(color: white),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Padding(
                  padding: const EdgeInsets.only(right: 72),
                  child: Text(
                    context.localization.coinHowToEarn,
                  ).bodySm(color: white.withValues(alpha: 0.7)),
                ),
                const SizedBox(height: 16),
                _couponsButton(context),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _couponsButton(BuildContext context) {
    final white = context.appColors.static.white;
    return BounceTap(
      onTap: onCouponsTap,
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        decoration: BoxDecoration(
          color: white.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            Assets.svg.iconTicket.path.toSvgImage(
              width: 20,
              height: 20,
              tintColor: white,
            ),
            Text(context.localization.coinMyCoupons).labelMd(color: white),
            Assets.svg.iconArrowRight.path.toSvgImage(
              width: 16,
              height: 16,
              tintColor: white.withValues(alpha: 0.6),
            ),
          ],
        ),
      ),
    );
  }
}

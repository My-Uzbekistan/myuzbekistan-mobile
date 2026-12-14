import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinMarketHero extends StatelessWidget {
  final CoinBalance? balance;
  final VoidCallback onGiftsTap;
  final VoidCallback onHistoryTap;

  const CoinMarketHero({
    super.key,
    required this.balance,
    required this.onGiftsTap,
    required this.onHistoryTap,
  });

  @override
  Widget build(BuildContext context) {
    final white = context.appColors.static.white;
    final balance = this.balance;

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
                      child:
                          balance == null
                              ? Text(
                                "—",
                                style: CustomTypography.H1.copyWith(
                                  color: white,
                                ),
                              )
                              : CoinAmountText(
                                amount: balance.balance,
                                style: CustomTypography.H1.copyWith(
                                  color: white,
                                ),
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
                if (balance != null) ...[
                  const SizedBox(height: 14),
                  Row(
                    spacing: 8,
                    children: [
                      _stat(
                        context,
                        label: context.localization.coinTotalEarned,
                        amount: balance.totalEarned,
                      ),
                      _stat(
                        context,
                        label: context.localization.coinTotalSpent,
                        amount: balance.totalSpent,
                      ),
                    ],
                  ),
                ],
                const SizedBox(height: 16),
                Row(
                  spacing: 8,
                  children: [
                    Expanded(
                      child: _button(
                        context,
                        iconPath: Assets.svg.iconTicket.path,
                        label: context.localization.coinMyGifts,
                        onTap: onGiftsTap,
                      ),
                    ),
                    Expanded(
                      child: _button(
                        context,
                        iconPath: Assets.svg.iconClock.path,
                        label: context.localization.coinHistory,
                        onTap: onHistoryTap,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stat(
    BuildContext context, {
    required String label,
    required int amount,
  }) {
    final white = context.appColors.static.white;
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        decoration: BoxDecoration(
          color: white.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 2,
          children: [
            Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ).bodyXsm(color: white.withValues(alpha: 0.6)),
            CoinAmountText(
              amount: amount,
              animate: false,
              style: CustomTypography.labelMd.copyWith(color: white),
            ),
          ],
        ),
      ),
    );
  }

  Widget _button(
    BuildContext context, {
    required String iconPath,
    required String label,
    required VoidCallback onTap,
  }) {
    final white = context.appColors.static.white;
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: BounceTap(
        onTap: onTap,
        child: Container(
          height: 44,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: white.withValues(alpha: 0.14),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 8,
            children: [
              iconPath.toSvgImage(width: 18, height: 18, tintColor: white),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ).labelMd(color: white),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

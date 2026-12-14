import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinMarketCard extends StatelessWidget {
  final int? balance;
  final VoidCallback? onTap;

  const CoinMarketCard({super.key, required this.balance, this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final white = colors.static.white;

    return Semantics(
      button: true,
      label: context.localization.coinMarketTitle,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colors.accent.coinSurface,
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: white.withValues(alpha: 0.08), width: 2),
          ),
          child: Stack(
            children: [
              const Positioned.fill(child: CoinGlowBackground()),
              const Positioned(
                right: -14,
                bottom: -26,
                child: CoinIcon(size: 88),
              ),
              const Positioned(
                right: 60,
                bottom: 10,
                child: CoinIcon(size: 28),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 14, 16, 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  spacing: 8,
                  children: [
                    SizedBox(
                      height: 36,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          _wordmark(context),
                          if (balance != null) _balancePill(context, balance!),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 96),
                      child: Text(
                        context.localization.coinMarketCardSubtitle,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).labelMd(color: white),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _wordmark(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 8,
      children: [
        const CoinIcon(size: 24),
        Text(
          context.localization.coinMarketTitle,
          style: CustomTypography.H3.copyWith(
            color: context.appColors.static.white,
            fontStyle: FontStyle.italic,
          ),
        ),
      ],
    );
  }

  Widget _balancePill(BuildContext context, int balance) {
    final white = context.appColors.static.white;
    return Flexible(
      child: Container(
        padding: const EdgeInsets.fromLTRB(8, 8, 12, 8),
        decoration: BoxDecoration(
          color: white.withValues(alpha: 0.16),
          borderRadius: BorderRadius.circular(50),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 4,
          children: [
            const CoinIcon(size: 20),
            Flexible(
              child: CoinAmountText(
                amount: balance,
                style: CustomTypography.labelSm.copyWith(color: white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

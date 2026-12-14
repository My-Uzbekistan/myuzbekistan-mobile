import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';

enum CoinBalanceChipStyle { media, surface }

class CoinBalanceChip extends StatelessWidget {
  const CoinBalanceChip({
    super.key,
    required this.balance,
    this.style = CoinBalanceChipStyle.surface,
    this.height = 32,
    this.onTap,
    this.semanticsLabel,
    this.animated = false,
  });

  final int balance;
  final CoinBalanceChipStyle style;
  final double height;
  final VoidCallback? onTap;
  final String? semanticsLabel;
  final bool animated;

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final isMedia = style == CoinBalanceChipStyle.media;
    final textColor =
        isMedia ? colors.service.onMedia : colors.textIconColor.primary;
    final iconSize = height >= 40 ? 22.0 : 18.0;

    return Semantics(
      button: onTap != null,
      label: semanticsLabel,
      value: CoinAmountText.format(balance),
      excludeSemantics: true,
      child: BounceTap(
        onTap: onTap,
        child: Container(
          height: height,
          padding: EdgeInsets.only(
            left: (height - iconSize) / 2,
            right: height >= 40 ? 14 : 12,
          ),
          decoration: BoxDecoration(
            color: isMedia ? null : colors.background.elevation2Alt,
            borderRadius: BorderRadius.circular(height / 2),
            border: isMedia
                ? Border.all(
                    color: colors.service.onMedia.withValues(alpha: 0.2))
                : null,
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            spacing: 6,
            children: [
              CoinIcon(size: iconSize, animated: animated),
              CoinAmountText(
                amount: balance,
                style: (height >= 40
                        ? CustomTypography.labelMd
                        : CustomTypography.labelSm)
                    .copyWith(color: textColor),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

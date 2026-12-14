import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

import 'coin_purchase_success_action.dart';

class CoinPurchaseSuccessSheet extends StatelessWidget {
  const CoinPurchaseSuccessSheet({super.key});

  static Future<CoinPurchaseSuccessAction?> show(BuildContext context) {
    return showModalBottomSheet<CoinPurchaseSuccessAction>(
      context: context,
      useSafeArea: true,
      backgroundColor: context.appColors.background.elevation1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => const CoinPurchaseSuccessSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: EdgeInsets.fromLTRB(
        16,
        8,
        16,
        MediaQuery.paddingOf(context).bottom + 16,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SheetGrabber(),
          const SizedBox(height: 24),
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 0.4, end: 1),
            duration: const Duration(milliseconds: 650),
            curve: Curves.elasticOut,
            builder:
                (context, scale, child) =>
                    Transform.scale(scale: scale, child: child),
            child: const CoinIcon(size: 72),
          ),
          const SizedBox(height: 20),
          Text(
            context.localization.coinPurchaseSuccessTitle,
            textAlign: TextAlign.center,
          ).h2(color: colors.textIconColor.primary),
          const SizedBox(height: 8),
          Text(
            context.localization.coinPurchaseSuccessMessage,
            textAlign: TextAlign.center,
          ).bodyMd(color: colors.textIconColor.secondary),
          const SizedBox(height: 24),
          AppActionButton(
            actionText: context.localization.coinShowCoupon,
            onPressed:
                () => Navigator.of(
                  context,
                ).pop(CoinPurchaseSuccessAction.showCoupon),
          ),
          const SizedBox(height: 8),
          AppActionButton(
            type: ActionButtonType.text,
            actionText: context.localization.coinContinueShopping,
            onPressed:
                () => Navigator.of(
                  context,
                ).pop(CoinPurchaseSuccessAction.continueShopping),
          ),
        ],
      ),
    );
  }
}

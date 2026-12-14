import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

import '../../widgets/coin_code_box.dart';
import 'coin_purchase_success_action.dart';

class CoinPurchaseSuccessSheet extends StatelessWidget {
  final CoinOrder order;

  const CoinPurchaseSuccessSheet({super.key, required this.order});

  static Future<CoinPurchaseSuccessAction?> show(
    BuildContext context, {
    required CoinOrder order,
  }) {
    return showModalBottomSheet<CoinPurchaseSuccessAction>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: context.appColors.background.elevation1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => CoinPurchaseSuccessSheet(order: order),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final langCode = Localizations.localeOf(context).languageCode;
    final code = order.code;
    final expiresAt = order.expiresAt;
    final premiumUntil = order.premiumUntil;

    return SingleChildScrollView(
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
          const SizedBox(height: 6),
          Text(
            order.title,
            textAlign: TextAlign.center,
          ).bodyMd(color: colors.textIconColor.secondary),
          const SizedBox(height: 20),
          if (code != null && code.isNotEmpty) ...[
            CoinCodeBox(code: code),
            const SizedBox(height: 10),
            Text(
              expiresAt == null
                  ? context.localization.coinPurchaseSuccessCode
                  : context.localization.coinValidUntil(
                    expiresAt.toFormatDMMMY(langCode),
                  ),
              textAlign: TextAlign.center,
            ).bodySm(color: colors.textIconColor.tertiary),
          ] else if (premiumUntil != null)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: colors.accent.premium.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                context.localization.coinPurchaseSuccessPremium(
                  premiumUntil.toFormatDMMMY(langCode),
                ),
                textAlign: TextAlign.center,
              ).labelMd(color: colors.textIconColor.primary),
            ),
          const SizedBox(height: 24),
          AppActionButton(
            actionText: context.localization.coinDone,
            onPressed:
                () => Navigator.of(context).pop(CoinPurchaseSuccessAction.done),
          ),
          const SizedBox(height: 8),
          AppActionButton(
            type: ActionButtonType.text,
            actionText: context.localization.coinMyGifts,
            onPressed:
                () => Navigator.of(
                  context,
                ).pop(CoinPurchaseSuccessAction.showGift),
          ),
        ],
      ),
    );
  }
}

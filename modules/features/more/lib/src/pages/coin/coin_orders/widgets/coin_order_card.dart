import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

import '../../widgets/coin_gift_image.dart';
import '../../widgets/coin_order_status_chip.dart';

class CoinOrderCard extends StatelessWidget {
  final CoinOrder order;
  final VoidCallback onTap;

  const CoinOrderCard({super.key, required this.order, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final code = order.code;

    return Semantics(
      button: true,
      label: order.title,
      child: BounceTap(
        onTap: onTap,
        child: Opacity(
          opacity: order.isActive ? 1 : 0.64,
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: colors.background.elevation1,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              spacing: 12,
              children: [
                Row(
                  spacing: 12,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ClipRRect(
                      borderRadius: BorderRadius.circular(14),
                      child: SizedBox.square(
                        dimension: 64,
                        child: CoinGiftImage(url: order.image, iconSize: 28),
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 4,
                        children: [
                          CoinOrderStatusChip(status: order.status),
                          Text(
                            order.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ).labelMd(color: colors.textIconColor.primary),
                          Text(
                            _meta(context),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ).bodySm(color: colors.textIconColor.tertiary),
                        ],
                      ),
                    ),
                  ],
                ),
                if (order.isActive && code != null && code.isNotEmpty)
                  _codeRow(context, code),
              ],
            ),
          ),
        ),
      ),
    );
  }

  String _meta(BuildContext context) {
    final langCode = Localizations.localeOf(context).languageCode;
    final premiumUntil = order.premiumUntil;
    final expiresAt = order.expiresAt;
    if (premiumUntil != null) {
      return context.localization.coinPremiumUntil(
        premiumUntil.toFormatDMMMY(langCode),
      );
    }
    if (expiresAt != null) {
      return context.localization.coinValidUntil(
        expiresAt.toFormatDMMMY(langCode),
      );
    }
    return order.createdAt.toFormatDMMMY(langCode);
  }

  Widget _codeRow(BuildContext context, String code) {
    final colors = context.appColors;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        Clipboard.setData(ClipboardData(text: code));
        HapticFeedback.lightImpact();
        Toast.showToast(context.localization.coinCopied);
      },
      child: Container(
        height: 44,
        padding: const EdgeInsets.only(left: 14, right: 6),
        decoration: BoxDecoration(
          color: colors.fill.quaternary,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                code,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: CustomTypography.labelLg.copyWith(
                  color: colors.textIconColor.primary,
                  letterSpacing: 1.2,
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ),
            Semantics(
              button: true,
              label: context.localization.coinCopy,
              child: SizedBox.square(
                dimension: 36,
                child: Icon(
                  Icons.copy_rounded,
                  size: 18,
                  color: colors.brandSeaBlue,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

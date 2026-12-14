import 'dart:async';

import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

import '../coin_coupons/widgets/coin_coupon_status_chip.dart';

class CoinCouponDetailPage extends StatelessWidget {
  final CoinCoupon coupon;

  const CoinCouponDetailPage({super.key, required this.coupon});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final langCode = Localizations.localeOf(context).languageCode;
    final topPadding =
        GradientAppBar.navbarHeight + MediaQuery.paddingOf(context).top + 16;

    return Scaffold(
      backgroundColor: colors.background.underlayer,
      extendBodyBehindAppBar: true,
      appBar: GradientAppBar(
        centerTitle: true,
        toolbarHeight: GradientAppBar.navbarHeight,
        widget: Text(
          coupon.partner,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ).labelLg(color: colors.textIconColor.primary),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.fromLTRB(
          16,
          topPadding,
          16,
          MediaQuery.paddingOf(context).bottom + 24,
        ),
        children: [
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: colors.background.elevation1,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: ColoredBox(
                    color: colors.fill.quaternary,
                    child: AppNetworkImage(coupon.image, fit: BoxFit.cover),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 8,
                    children: [
                      CoinCouponStatusChip(status: coupon.status),
                      Text(
                        coupon.title,
                      ).h2(color: colors.textIconColor.primary),
                      Text(
                        coupon.body,
                      ).bodyMd(color: colors.textIconColor.secondary),
                    ],
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                  child: _PromoCodeBox(
                    code: coupon.promoCode,
                    isActive: coupon.isActive,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
            decoration: BoxDecoration(
              color: colors.background.elevation1,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              children: [
                _infoRow(
                  context,
                  iconPath: Assets.svg.iconClock.path,
                  text: context.localization.coinValidUntil(
                    coupon.expiresAt.toFormatDMMMY(langCode),
                  ),
                ),
                Divider(height: 1, color: colors.stroke.nonOpaque),
                _infoRow(
                  context,
                  iconPath: Assets.svg.calendarLine.path,
                  text: context.localization.coinPurchasedAt(
                    coupon.purchasedAt.toFormatDMMMY(langCode),
                  ),
                ),
                Divider(height: 1, color: colors.stroke.nonOpaque),
                _infoRow(
                  context,
                  iconPath: Assets.svg.iconTicket.path,
                  text: context.localization.coinPrice,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    spacing: 4,
                    children: [
                      const CoinIcon(size: 18),
                      CoinAmountText(
                        amount: coupon.price,
                        animate: false,
                        style: CustomTypography.labelMd.copyWith(
                          color: colors.textIconColor.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(
    BuildContext context, {
    required String iconPath,
    required String text,
    Widget? trailing,
  }) {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        spacing: 12,
        children: [
          iconPath.toSvgImage(
            width: 20,
            height: 20,
            tintColor: colors.textIconColor.secondary,
          ),
          Expanded(
            child: Text(text).bodyMd(color: colors.textIconColor.primary),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}

class _PromoCodeBox extends HookWidget {
  final String code;
  final bool isActive;

  const _PromoCodeBox({required this.code, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final copied = useState(false);
    final timer = useRef<Timer?>(null);
    useEffect(() => () => timer.value?.cancel(), const []);

    void copy() {
      Clipboard.setData(ClipboardData(text: code));
      HapticFeedback.lightImpact();
      Toast.showToast(context.localization.coinCopied);
      copied.value = true;
      timer.value?.cancel();
      timer.value = Timer(
        const Duration(seconds: 2),
        () => copied.value = false,
      );
    }

    final accent =
        isActive ? colors.brandSeaBlue : colors.textIconColor.tertiary;

    return Semantics(
      button: true,
      label: context.localization.coinPromoCode,
      value: code,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: copy,
        child: CustomPaint(
          painter: _DashedBorderPainter(color: accent),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 12, 12),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        context.localization.coinPromoCode,
                      ).bodyXsm(color: colors.textIconColor.secondary),
                      SelectableText(
                        code,
                        maxLines: 1,
                        style: CustomTypography.labelLg.copyWith(
                          color: colors.textIconColor.primary,
                          letterSpacing: 1.5,
                          fontFeatures: const [FontFeature.tabularFigures()],
                          decoration:
                              isActive ? null : TextDecoration.lineThrough,
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder:
                      (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                  child: Container(
                    key: ValueKey(copied.value),
                    height: 36,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: copied.value ? colors.colors.green : accent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 6,
                      children: [
                        Icon(
                          copied.value
                              ? Icons.check_rounded
                              : Icons.copy_rounded,
                          size: 16,
                          color: colors.static.white,
                        ),
                        Text(
                          context.localization.coinCopy,
                        ).labelSm(color: colors.static.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;

  const _DashedBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final path =
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Offset.zero & size,
            const Radius.circular(16),
          ).deflate(0.75),
        );
    final paint =
        Paint()
          ..color = color.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5;

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 6), paint);
        distance += 10;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}

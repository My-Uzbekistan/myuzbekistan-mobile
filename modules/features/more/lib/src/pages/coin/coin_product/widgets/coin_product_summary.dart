import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinProductSummary extends StatelessWidget {
  final CoinProductDetail product;

  const CoinProductSummary({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color:
                  product.type == CoinProductType.premium
                      ? colors.accent.premium.withValues(alpha: 0.16)
                      : colors.nonOpaque.blue,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              context.localization.coinProductType(product.type.name),
            ).labelSm(
              color:
                  product.type == CoinProductType.premium
                      ? colors.accent.premium
                      : colors.colors.blue,
            ),
          ),
          const SizedBox(height: 10),
          Text(product.title).h2(color: colors.textIconColor.primary),
          const SizedBox(height: 14),
          Row(
            spacing: 8,
            children: [
              const CoinIcon(size: 28),
              Flexible(
                child: CoinAmountText(
                  amount: product.price,
                  animate: false,
                  style: CustomTypography.H2.copyWith(
                    color: colors.textIconColor.primary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Wrap(spacing: 8, runSpacing: 8, children: _tags(context)),
        ],
      ),
    );
  }

  List<Widget> _tags(BuildContext context) {
    final colors = context.appColors;
    final premiumDays = product.premiumDays;
    final validDays = product.couponValidDays;
    final reason = product.unavailableReason;

    return [
      if (product.type == CoinProductType.premium && premiumDays != null)
        _tag(
          context,
          iconPath: Assets.svg.calendarLine.path,
          text: context.localization.coinPremiumDays(premiumDays),
          color: colors.textIconColor.secondary,
        ),
      if (product.type == CoinProductType.coupon)
        _tag(
          context,
          iconPath: Assets.svg.iconClock.path,
          text:
              validDays == null
                  ? context.localization.coinCouponNoExpiry
                  : context.localization.coinCouponValidity(validDays),
          color: colors.textIconColor.secondary,
        ),
      if (!product.available)
        _tag(
          context,
          iconPath: Assets.svg.iconTicket.path,
          text:
              reason == CoinUnavailableReason.limitReached
                  ? context.localization.coinLimitReached
                  : context.localization.coinOutOfStock,
          color: colors.colors.orange,
        ),
    ];
  }

  Widget _tag(
    BuildContext context, {
    required String iconPath,
    required String text,
    required Color color,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: context.appColors.fill.quaternary,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          iconPath.toSvgImage(width: 16, height: 16, tintColor: color),
          Flexible(child: Text(text).labelSm(color: color)),
        ],
      ),
    );
  }
}

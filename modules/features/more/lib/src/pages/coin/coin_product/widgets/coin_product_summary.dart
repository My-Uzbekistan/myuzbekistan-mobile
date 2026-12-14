import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinProductSummary extends StatelessWidget {
  final CoinProduct product;

  const CoinProductSummary({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final oldPrice = product.oldPrice;

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            spacing: 8,
            children: [
              ClipOval(
                child: SizedBox.square(
                  dimension: 24,
                  child: ColoredBox(
                    color: colors.fill.quaternary,
                    child: AppNetworkImage(
                      product.partnerLogo,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Text(
                  product.partner,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ).bodySm(color: colors.textIconColor.secondary),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Text(product.title).h2(color: colors.textIconColor.primary),
          const SizedBox(height: 14),
          Row(
            spacing: 8,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const CoinIcon(size: 28),
              CoinAmountText(
                amount: product.price,
                animate: false,
                style: CustomTypography.H2.copyWith(
                  color: colors.textIconColor.primary,
                ),
              ),
              if (oldPrice != null && product.discountPercent > 0) ...[
                Text(
                  CoinAmountText.format(oldPrice),
                  style: CustomTypography.bodyMd.copyWith(
                    color: colors.textIconColor.tertiary,
                    decoration: TextDecoration.lineThrough,
                    decorationColor: colors.textIconColor.tertiary,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: colors.nonOpaque.red,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    "−${product.discountPercent}%",
                  ).labelSm(color: colors.colors.red),
                ),
              ],
            ],
          ),
          const SizedBox(height: 16),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _tag(
                context,
                iconPath: Assets.svg.iconClock.path,
                text: context.localization.coinValidity(product.validityDays),
                color: colors.textIconColor.secondary,
              ),
              _tag(
                context,
                iconPath: Assets.svg.iconTicket.path,
                text:
                    product.isAvailable
                        ? context.localization.coinLeftCount(product.available)
                        : context.localization.coinOutOfStock,
                color:
                    !product.isAvailable || product.available < 10
                        ? colors.colors.orange
                        : colors.textIconColor.secondary,
              ),
            ],
          ),
        ],
      ),
    );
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

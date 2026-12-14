import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinProductCard extends StatelessWidget {
  final CoinProduct product;
  final VoidCallback onTap;

  const CoinProductCard({
    super.key,
    required this.product,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Semantics(
      button: true,
      label: product.title,
      value: CoinAmountText.format(product.price),
      child: BounceTap(
        onTap: onTap,
        child: Container(
          clipBehavior: Clip.antiAlias,
          decoration: BoxDecoration(
            color: colors.background.elevation1,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(aspectRatio: 4 / 3, child: _image(context)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _partner(context),
                      const SizedBox(height: 4),
                      Text(
                        product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).labelMd(color: colors.textIconColor.primary),
                      const Spacer(),
                      _price(context),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _image(BuildContext context) {
    final colors = context.appColors;
    return Stack(
      fit: StackFit.expand,
      children: [
        ColoredBox(
          color: colors.fill.quaternary,
          child: AppNetworkImage(product.image, fit: BoxFit.cover),
        ),
        if (product.discountPercent > 0)
          Positioned(
            left: 8,
            top: 8,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: colors.colors.red,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                "−${product.discountPercent}%",
              ).labelSm(color: colors.static.white),
            ),
          ),
        if (!product.isAvailable)
          ColoredBox(
            color: colors.service.scrim,
            child: Center(
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4,
                ),
                decoration: BoxDecoration(
                  color: colors.service.glass,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  context.localization.coinOutOfStock,
                ).labelSm(color: colors.service.onMedia),
              ),
            ),
          ),
      ],
    );
  }

  Widget _partner(BuildContext context) {
    final colors = context.appColors;
    return Row(
      spacing: 6,
      children: [
        ClipOval(
          child: SizedBox.square(
            dimension: 16,
            child: AppNetworkImage(product.partnerLogo, fit: BoxFit.cover),
          ),
        ),
        Expanded(
          child: Text(
            product.partner,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ).bodyXsm(color: colors.textIconColor.secondary),
        ),
      ],
    );
  }

  Widget _price(BuildContext context) {
    final colors = context.appColors;
    final oldPrice = product.oldPrice;
    return Row(
      spacing: 4,
      children: [
        const CoinIcon(size: 18),
        CoinAmountText(
          amount: product.price,
          animate: false,
          style: CustomTypography.labelLg.copyWith(
            color:
                product.isAvailable
                    ? colors.textIconColor.primary
                    : colors.textIconColor.tertiary,
          ),
        ),
        if (oldPrice != null && product.discountPercent > 0)
          Flexible(
            child: Text(
              CoinAmountText.format(oldPrice),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: CustomTypography.bodySm.copyWith(
                color: colors.textIconColor.tertiary,
                decoration: TextDecoration.lineThrough,
                decorationColor: colors.textIconColor.tertiary,
              ),
            ),
          ),
      ],
    );
  }
}

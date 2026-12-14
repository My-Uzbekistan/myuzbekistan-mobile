import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

import '../../widgets/coin_gift_image.dart';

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
                      Text(
                        product.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).labelMd(
                        color:
                            product.available
                                ? colors.textIconColor.primary
                                : colors.textIconColor.tertiary,
                      ),
                      const Spacer(),
                      Row(
                        spacing: 4,
                        children: [
                          const CoinIcon(size: 18),
                          Flexible(
                            child: CoinAmountText(
                              amount: product.price,
                              animate: false,
                              style: CustomTypography.labelLg.copyWith(
                                color:
                                    product.available
                                        ? colors.textIconColor.primary
                                        : colors.textIconColor.tertiary,
                              ),
                            ),
                          ),
                        ],
                      ),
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
    final image = CoinGiftImage(url: product.image);
    if (product.available) return image;

    return Stack(
      fit: StackFit.expand,
      children: [
        ColorFiltered(
          colorFilter: const ColorFilter.matrix([
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0.2126,
            0.7152,
            0.0722,
            0,
            0,
            0,
            0,
            0,
            1,
            0,
          ]),
          child: image,
        ),
        ColoredBox(
          color: colors.service.scrim,
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
}

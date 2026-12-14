import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinProductBottomBar extends StatelessWidget {
  final CoinProductDetail product;
  final bool isPurchasing;
  final VoidCallback onGet;

  const CoinProductBottomBar({
    super.key,
    required this.product,
    required this.isPurchasing,
    required this.onGet,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final shortage = product.shortage;
    final showShortage = product.available && shortage > 0;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Row(
            spacing: 6,
            children: [
              Expanded(
                child:
                    showShortage
                        ? Text(
                          context.localization.coinNotEnough(
                            CoinAmountText.format(shortage),
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ).bodySm(color: colors.colors.red)
                        : Text(
                          context.localization.coinYourBalance,
                        ).bodyMd(color: colors.textIconColor.secondary),
              ),
              const CoinIcon(size: 20),
              CoinAmountText(
                amount: product.balance,
                style: CustomTypography.labelLg.copyWith(
                  color:
                      showShortage
                          ? colors.colors.red
                          : colors.textIconColor.primary,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: AppActionButton(
            actionText: _actionText(context),
            isLoading: isPurchasing,
            disable: !product.canPurchase,
            onPressed: onGet,
          ),
        ),
        SizedBox(height: MediaQuery.paddingOf(context).bottom + 8),
      ],
    ).shadow(
      context,
      backgroundColor: colors.textIconColor.oposite,
      borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
    );
  }

  String _actionText(BuildContext context) {
    if (!product.available) {
      return product.unavailableReason == CoinUnavailableReason.limitReached
          ? context.localization.coinLimitReached
          : context.localization.coinOutOfStock;
    }
    return "${context.localization.coinGet} · ${CoinAmountText.format(product.price)}";
  }
}

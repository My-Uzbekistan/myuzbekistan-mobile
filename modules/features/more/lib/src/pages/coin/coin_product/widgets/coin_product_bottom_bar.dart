import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:more/src/core/extension.dart';

class CoinProductBottomBar extends StatelessWidget {
  final CoinProduct product;
  final int quantity;
  final int maxQuantity;
  final int total;
  final int balance;
  final bool isPurchasing;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onBuy;

  const CoinProductBottomBar({
    super.key,
    required this.product,
    required this.quantity,
    required this.maxQuantity,
    required this.total,
    required this.balance,
    required this.isPurchasing,
    required this.onQuantityChanged,
    required this.onBuy,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final shortage = total - balance;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
          child: Row(
            children: [
              Expanded(
                child:
                    shortage > 0 && product.isAvailable
                        ? Text(
                          context.localization.coinNotEnough(
                            CoinAmountText.format(shortage),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ).bodySm(color: colors.colors.red)
                        : Text(
                          context.localization.coinTotal,
                        ).bodyMd(color: colors.textIconColor.secondary),
              ),
              const CoinIcon(size: 20),
              const SizedBox(width: 6),
              CoinAmountText(
                amount: total,
                style: CustomTypography.labelLg.copyWith(
                  color:
                      shortage > 0
                          ? colors.colors.red
                          : colors.textIconColor.primary,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            spacing: 12,
            children: [
              if (product.isAvailable) _stepper(context),
              Expanded(
                child: AppActionButton(
                  actionText:
                      product.isAvailable
                          ? context.localization.coinBuy
                          : context.localization.coinOutOfStock,
                  isLoading: isPurchasing,
                  disable: !product.isAvailable || shortage > 0,
                  onPressed: onBuy,
                ),
              ),
            ],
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

  Widget _stepper(BuildContext context) {
    final colors = context.appColors;
    final canDecrease = quantity > 1 && !isPurchasing;
    final canIncrease = quantity < maxQuantity && !isPurchasing;

    return Container(
      height: 44,
      decoration: BoxDecoration(
        color: colors.fill.quaternary,
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _stepButton(
            context,
            glyph: CartGlyph.minus,
            enabled: canDecrease,
            onTap: () => onQuantityChanged(quantity - 1),
          ),
          SizedBox(
            width: 28,
            child: Text(
              "$quantity",
              textAlign: TextAlign.center,
            ).labelMd(color: colors.textIconColor.primary),
          ),
          _stepButton(
            context,
            glyph: CartGlyph.plus,
            enabled: canIncrease,
            onTap: () => onQuantityChanged(quantity + 1),
          ),
        ],
      ),
    );
  }

  Widget _stepButton(
    BuildContext context, {
    required CartGlyph glyph,
    required bool enabled,
    required VoidCallback onTap,
  }) {
    final color = context.appColors.textIconColor.primary;
    return Semantics(
      button: true,
      enabled: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap:
            enabled
                ? () {
                  HapticFeedback.selectionClick();
                  onTap();
                }
                : null,
        child: SizedBox(
          width: 44,
          height: 44,
          child: Center(
            child: CartGlyphIcon(
              glyph: glyph,
              color: enabled ? color : color.withValues(alpha: 0.3),
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinProductInfo extends StatelessWidget {
  final CoinProduct product;

  const CoinProductInfo({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      spacing: 8,
      children: [
        _section(
          context,
          title: context.localization.coinAboutProduct,
          child: Text(
            product.description,
          ).bodyMd(color: colors.textIconColor.secondary),
        ),
        if (product.terms.isNotEmpty)
          _section(
            context,
            title: context.localization.coinTerms,
            child: Column(
              spacing: 12,
              children:
                  product.terms.map((term) => _term(context, term)).toList(),
            ),
          ),
      ],
    );
  }

  Widget _section(
    BuildContext context, {
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: context.appColors.background.elevation1,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 12,
        children: [
          Text(title).h3(color: context.appColors.textIconColor.primary),
          child,
        ],
      ),
    );
  }

  Widget _term(BuildContext context, String term) {
    final colors = context.appColors;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 10,
      children: [
        Container(
          width: 20,
          height: 20,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            color: colors.nonOpaque.green,
            shape: BoxShape.circle,
          ),
          child: Assets.svg.iconCheck.path.toSvgImage(
            width: 12,
            height: 12,
            tintColor: colors.colors.green,
          ),
        ),
        Expanded(child: Text(term).bodyMd(color: colors.textIconColor.primary)),
      ],
    );
  }
}

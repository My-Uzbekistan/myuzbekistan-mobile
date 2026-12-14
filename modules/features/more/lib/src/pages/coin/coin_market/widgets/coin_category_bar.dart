import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinCategoryBar extends StatelessWidget {
  final List<CoinProductCategory> categories;
  final CoinProductCategory? selected;
  final ValueChanged<CoinProductCategory?> onSelect;

  const CoinCategoryBar({
    super.key,
    required this.categories,
    required this.selected,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    final items = <CoinProductCategory?>[null, ...categories];

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: items.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final category = items[index];
          return _chip(
            context,
            label:
                category == null
                    ? context.localization.coinCategoryAll
                    : context.localization.coinCategory(category.name),
            isSelected: category == selected,
            onTap: () => onSelect(category),
          );
        },
      ),
    );
  }

  Widget _chip(
    BuildContext context, {
    required String label,
    required bool isSelected,
    required VoidCallback onTap,
  }) {
    final colors = context.appColors;
    return Semantics(
      selected: isSelected,
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOut,
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 14),
          decoration: BoxDecoration(
            color:
                isSelected
                    ? colors.textIconColor.primary
                    : colors.background.elevation1,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Text(label).labelSm(
            color:
                isSelected
                    ? colors.textIconColor.oposite
                    : colors.textIconColor.primary,
          ),
        ),
      ),
    );
  }
}

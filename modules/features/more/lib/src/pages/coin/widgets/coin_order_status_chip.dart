import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinOrderStatusChip extends StatelessWidget {
  final CoinOrderStatus status;

  const CoinOrderStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final (background, foreground) = switch (status) {
      CoinOrderStatus.active => (colors.nonOpaque.green, colors.colors.green),
      CoinOrderStatus.used => (
        colors.fill.quaternary,
        colors.textIconColor.secondary,
      ),
      CoinOrderStatus.expired => (colors.nonOpaque.red, colors.colors.red),
      CoinOrderStatus.cancelled => (
        colors.nonOpaque.yellow,
        colors.colors.orange,
      ),
    };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        context.localization.coinOrderStatus(status.name),
      ).labelSm(color: foreground),
    );
  }
}

import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinCouponStatusChip extends StatelessWidget {
  final CoinCouponStatus status;
  final bool onMedia;

  const CoinCouponStatusChip({
    super.key,
    required this.status,
    this.onMedia = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final (background, foreground) =
        onMedia
            ? switch (status) {
              CoinCouponStatus.active => (
                colors.colors.green,
                colors.static.white,
              ),
              CoinCouponStatus.used => (
                colors.service.heroSurface,
                colors.static.white,
              ),
              CoinCouponStatus.expired => (
                colors.colors.red,
                colors.static.white,
              ),
            }
            : switch (status) {
              CoinCouponStatus.active => (
                colors.nonOpaque.green,
                colors.colors.green,
              ),
              CoinCouponStatus.used => (
                colors.fill.quaternary,
                colors.textIconColor.secondary,
              ),
              CoinCouponStatus.expired => (
                colors.nonOpaque.red,
                colors.colors.red,
              ),
            };

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Text(
        context.localization.coinCouponStatus(status.name),
      ).labelSm(color: foreground),
    );
  }
}

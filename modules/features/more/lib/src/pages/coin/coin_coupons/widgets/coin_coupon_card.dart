import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart';

import 'coin_coupon_status_chip.dart';

class CoinCouponCard extends StatelessWidget {
  final CoinCoupon coupon;
  final VoidCallback onTap;

  const CoinCouponCard({super.key, required this.coupon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final langCode = Localizations.localeOf(context).languageCode;

    return Semantics(
      button: true,
      label: coupon.title,
      child: BounceTap(
        onTap: onTap,
        child: _dimmedIfArchived(
          Container(
            clipBehavior: Clip.antiAlias,
            decoration: BoxDecoration(
              color: colors.background.elevation1,
              borderRadius: BorderRadius.circular(24),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AspectRatio(
                  aspectRatio: 21 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      ColoredBox(
                        color: colors.fill.quaternary,
                        child: AppNetworkImage(coupon.image, fit: BoxFit.cover),
                      ),
                      Positioned(
                        left: 12,
                        top: 12,
                        child: CoinCouponStatusChip(
                          status: coupon.status,
                          onMedia: true,
                        ),
                      ),
                    ],
                  ),
                ),
                _perforation(context),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 6,
                    children: [
                      Text(
                        coupon.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).labelLg(color: colors.textIconColor.primary),
                      Text(
                        coupon.body,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ).bodySm(color: colors.textIconColor.secondary),
                      const SizedBox(height: 4),
                      Row(
                        spacing: 6,
                        children: [
                          Assets.svg.iconClock.path.toSvgImage(
                            width: 16,
                            height: 16,
                            tintColor: colors.textIconColor.tertiary,
                          ),
                          Expanded(
                            child: Text(
                              context.localization.coinValidUntil(
                                coupon.expiresAt.toFormatDMMMY(langCode),
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ).bodySm(color: colors.textIconColor.tertiary),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _dimmedIfArchived(Widget child) =>
      coupon.isActive ? child : Opacity(opacity: 0.64, child: child);

  Widget _perforation(BuildContext context) {
    final underlayer = context.appColors.background.underlayer;
    final dash = context.appColors.stroke.nonOpaque;
    return SizedBox(
      height: 24,
      child: Row(
        children: [
          Transform.translate(
            offset: const Offset(-12, 0),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: underlayer,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Expanded(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final count = (constraints.maxWidth / 10).floor();
                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(
                    count,
                    (_) => SizedBox(
                      width: 5,
                      height: 1.5,
                      child: ColoredBox(color: dash),
                    ),
                  ),
                );
              },
            ),
          ),
          Transform.translate(
            offset: const Offset(12, 0),
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: underlayer,
                shape: BoxShape.circle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

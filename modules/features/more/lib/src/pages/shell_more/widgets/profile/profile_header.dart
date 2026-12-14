import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart';

import 'profile_avatar_large.dart';

class ProfileHeader extends StatelessWidget {
  static double heightOf(
    BuildContext context, {
    required bool isGuest,
    required bool isPremium,
  }) {
    final premiumSubtitle = !isGuest && isPremium ? 16 + 4 : 0.0;

    return MediaQuery.of(context).padding.top +
        16 * 2 +
        120 +
        16 +
        28 +
        12 +
        30 +
        premiumSubtitle;
  }

  final bool isGuest;
  final String name;
  final String? photoUrl;
  final bool isLoading;
  final bool isPremium;

  const ProfileHeader({
    super.key,
    required this.isGuest,
    this.name = "",
    this.photoUrl,
    this.isLoading = false,
    this.isPremium = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 16,
        bottom: 16,
        left: 16,
        right: 16,
      ),
      decoration: BoxDecoration(
        color: context.appColors.background.elevation1,
        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(32)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        spacing: 16,
        children: [
          ProfileAvatarLarge(photoUrl: photoUrl, isLoading: isLoading),
          Column(
            spacing: 12,
            children: [
              Column(
                spacing: 4,
                children: [
                  Text(
                    isGuest ? context.localization.guest : name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ).h2(),
                  if (!isGuest && isPremium)
                    Text(
                      context.localization.premiumActiveSubtitle,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ).labelSm(color: context.appColors.accent.premiumDark),
                ],
              ),
              if (isGuest)
                GestureDetector(
                  onTap: () => context.more.pushAuthPage(),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 7,
                    ),
                    decoration: BoxDecoration(
                      color: context.appColors.brand,
                      borderRadius: BorderRadius.circular(56),
                    ),
                    child: Text(
                      context.localization.log_in,
                    ).labelSm(color: context.appColors.static.white),
                  ),
                )
              else
                Row(
                  mainAxisSize: MainAxisSize.min,
                  spacing: 8,
                  children: [
                    _editButton(context),
                    BlocBuilder<CoinCubit, CoinState>(
                      buildWhen:
                          (previous, current) =>
                              previous.enabled != current.enabled ||
                              previous.points != current.points,
                      builder: (context, coin) {
                        final points = coin.points;
                        if (!coin.enabled || points == null) {
                          return const SizedBox.shrink();
                        }
                        return CoinBalanceChip(
                          balance: points,
                          height: 30,
                          semanticsLabel: context.localization.coinBalance,
                          onTap: () => context.more.pushCoinMarketPage(),
                        );
                      },
                    ),
                  ],
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _editButton(BuildContext context) {
    return GestureDetector(
      onTap: () => context.more.pushEditProfilePage(),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        decoration: BoxDecoration(
          color: context.appColors.background.elevation2Alt,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 8,
          children: [
            SizedBox(
              width: 16,
              height: 16,
              child: ColorFiltered(
                colorFilter: ColorFilter.mode(
                  context.appColors.textIconColor.primary,
                  BlendMode.srcIn,
                ),
                child: Assets.svg.iconEditPen.svg(),
              ),
            ),
            Text(
              context.localization.edit,
            ).labelSm(color: context.appColors.textIconColor.primary),
          ],
        ),
      ),
    );
  }
}

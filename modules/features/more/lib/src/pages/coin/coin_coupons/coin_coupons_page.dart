import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart' hide Toast;

import 'bloc/coin_coupons_bloc.dart';
import 'widgets/coin_coupon_card.dart';

class CoinCouponsPage extends StatelessWidget {
  const CoinCouponsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinCouponsBloc>();
    final topPadding =
        GradientAppBar.navbarHeight + MediaQuery.paddingOf(context).top + 16;

    return Scaffold(
      backgroundColor: context.appColors.background.underlayer,
      extendBodyBehindAppBar: true,
      appBar: GradientAppBar(
        centerTitle: true,
        toolbarHeight: GradientAppBar.navbarHeight,
        widget: Text(
          context.localization.coinMyCoupons,
        ).labelLg(color: context.appColors.textIconColor.primary),
      ),
      body: BlocConsumer<CoinCouponsBloc, CoinCouponsState>(
        bloc: bloc,
        listenWhen:
            (previous, current) =>
                current.errorMessage != null &&
                previous.errorMessage != current.errorMessage,
        listener: (context, state) => Toast.showToast(state.errorMessage!),
        builder: (context, state) {
          return RefreshIndicator.adaptive(
            displacement: topPadding,
            triggerMode: RefreshIndicatorTriggerMode.anywhere,
            onRefresh: () async {
              bloc.add(CoinCouponsEvent.load());
              await bloc.stream.firstWhere((state) => !state.isLoading);
            },
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: topPadding)),
                SliverToBoxAdapter(
                  child: _segments(
                    context,
                    showArchive: state.showArchive,
                    onChanged:
                        (showArchive) => bloc.add(
                          CoinCouponsEvent.selectArchive(
                            showArchive: showArchive,
                          ),
                        ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                ..._body(context, state),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: MediaQuery.paddingOf(context).bottom + 16,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  List<Widget> _body(BuildContext context, CoinCouponsState state) {
    if (state.coupons.isEmpty && state.isLoading) {
      return [
        SliverPadding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          sliver: SliverList.separated(
            itemCount: 3,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder:
                (_, __) => const Shimmer.fromDefault(
                  child: ShimmerDefaultContainer(height: 240),
                ),
          ),
        ),
      ];
    }

    final coupons = state.visibleCoupons;
    if (coupons.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 64),
            child: AppEmptyView(
              icon: const CoinIcon(size: 64),
              title: context.localization.coinCouponsEmptyTitle,
              message: context.localization.coinCouponsEmptyMessage,
              actionText: context.localization.coinGoToMarket,
              onAction:
                  () =>
                      context.canPop()
                          ? context.pop()
                          : context.more.pushCoinMarketPage(),
            ),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverList.separated(
          itemCount: coupons.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final coupon = coupons[index];
            return CoinCouponCard(
              key: ValueKey(coupon.id),
              coupon: coupon,
              onTap:
                  () => context.more.pushCoinCouponDetailPage(coupon: coupon),
            );
          },
        ),
      ),
    ];
  }

  Widget _segments(
    BuildContext context, {
    required bool showArchive,
    required ValueChanged<bool> onChanged,
  }) {
    final colors = context.appColors;

    Widget segment(String label, bool value) {
      final isSelected = showArchive == value;
      return Expanded(
        child: Semantics(
          selected: isSelected,
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: () => onChanged(value),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              curve: Curves.easeOut,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? colors.background.elevation2 : null,
                borderRadius: BorderRadius.circular(18),
                boxShadow:
                    isSelected
                        ? [
                          BoxShadow(
                            color: colors.service.shadow,
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                        : null,
              ),
              child: Text(label).labelSm(
                color:
                    isSelected
                        ? colors.textIconColor.primary
                        : colors.textIconColor.secondary,
              ),
            ),
          ),
        ),
      );
    }

    return Container(
      height: 40,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: colors.fill.quaternary,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          segment(context.localization.coinCouponsActive, false),
          segment(context.localization.coinCouponsArchive, true),
        ],
      ),
    );
  }
}

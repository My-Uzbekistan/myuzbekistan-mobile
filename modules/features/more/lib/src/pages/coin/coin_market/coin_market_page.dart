import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart' hide Toast;

import '../widgets/coin_guard.dart';
import 'bloc/coin_market_bloc.dart';
import 'widgets/coin_market_hero.dart';
import 'widgets/coin_market_shimmer.dart';
import 'widgets/coin_partners_section.dart';
import 'widgets/coin_product_card.dart';

class CoinMarketPage extends StatelessWidget {
  const CoinMarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinMarketBloc>();
    final topPadding =
        GradientAppBar.navbarHeight + MediaQuery.paddingOf(context).top + 16;
    final width = MediaQuery.sizeOf(context).width;
    final crossAxisCount = ((width - 32 + 12) / (200 + 12)).floor().clamp(2, 5);
    final tileWidth = (width - 32 - 12 * (crossAxisCount - 1)) / crossAxisCount;
    final tileExtent =
        tileWidth * 3 / 4 + 30 + MediaQuery.textScalerOf(context).scale(62);

    return CoinGuard(
      child: Scaffold(
        backgroundColor: context.appColors.background.underlayer,
        extendBodyBehindAppBar: true,
        appBar: GradientAppBar(
          centerTitle: true,
          toolbarHeight: GradientAppBar.navbarHeight,
          widget: Text(
            context.localization.coinMarketTitle,
          ).labelLg(color: context.appColors.textIconColor.primary),
        ),
        body: BlocConsumer<CoinMarketBloc, CoinMarketState>(
          bloc: bloc,
          listenWhen:
              (previous, current) =>
                  current.errorMessage != null &&
                  previous.errorMessage != current.errorMessage,
          listener:
              (context, state) =>
                  CoinGuard.showError(context, state.errorMessage!),
          builder: (context, state) {
            return RefreshIndicator.adaptive(
              displacement: topPadding,
              triggerMode: RefreshIndicatorTriggerMode.anywhere,
              onRefresh: () async {
                bloc.add(CoinMarketEvent.load());
                await bloc.stream.firstWhere((state) => !state.isLoading);
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.depth == 0 &&
                      notification.metrics.axis == Axis.vertical &&
                      notification.metrics.extentAfter < 600 &&
                      state.hasMore &&
                      !state.isLoadingMore) {
                    bloc.add(CoinMarketEvent.loadMore());
                  }
                  return false;
                },
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(child: SizedBox(height: topPadding)),
                    SliverToBoxAdapter(
                      child: BlocSelector<CoinCubit, CoinState, CoinBalance?>(
                        selector: (state) => state.balance,
                        builder:
                            (context, balance) => CoinMarketHero(
                              balance: balance,
                              onGiftsTap:
                                  () => context.more.pushCoinOrdersPage(),
                              onHistoryTap:
                                  () => context.more.pushCoinHistoryPage(),
                            ),
                      ),
                    ),
                    if (state.partners.isNotEmpty)
                      SliverPadding(
                        padding: const EdgeInsets.only(top: 24),
                        sliver: SliverToBoxAdapter(
                          child: CoinPartnersSection(partners: state.partners),
                        ),
                      ),
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
                      sliver: SliverToBoxAdapter(
                        child: Text(
                          context.localization.coinGiftsTitle,
                        ).h3(color: context.appColors.textIconColor.primary),
                      ),
                    ),
                    ..._products(context, state, crossAxisCount, tileExtent),
                    if (state.isLoadingMore)
                      const SliverPadding(
                        padding: EdgeInsets.only(top: 16),
                        sliver: SliverToBoxAdapter(
                          child: Center(child: LoadingIndicator(size: 24)),
                        ),
                      ),
                    SliverToBoxAdapter(
                      child: SizedBox(
                        height: MediaQuery.paddingOf(context).bottom + 16,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  List<Widget> _products(
    BuildContext context,
    CoinMarketState state,
    int crossAxisCount,
    double tileExtent,
  ) {
    if (state.products.isEmpty && state.isLoading) {
      return [
        CoinMarketShimmer(
          crossAxisCount: crossAxisCount,
          tileExtent: tileExtent,
        ),
      ];
    }

    if (state.products.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 32),
            child:
                state.loadFailed
                    ? AppEmptyView(
                      title: context.localization.coinGenericError,
                      actionText: context.localization.coinRetry,
                      onAction:
                          () => context.read<CoinMarketBloc>().add(
                            CoinMarketEvent.load(),
                          ),
                    )
                    : AppEmptyView(
                      icon: const CoinIcon(size: 64),
                      title: context.localization.coinProductsEmpty,
                    ),
          ),
        ),
      ];
    }

    final products = state.products;
    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: crossAxisCount,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: tileExtent,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return CoinProductCard(
              key: ValueKey(product.id),
              product: product,
              onTap:
                  () => context.more.pushCoinProductPage(productId: product.id),
            );
          },
        ),
      ),
    ];
  }
}

import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart' hide Toast;

import 'bloc/coin_market_bloc.dart';
import 'widgets/coin_category_bar.dart';
import 'widgets/coin_market_hero.dart';
import 'widgets/coin_market_shimmer.dart';
import 'widgets/coin_product_card.dart';

class CoinMarketPage extends StatelessWidget {
  const CoinMarketPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinMarketBloc>();
    final topPadding =
        GradientAppBar.navbarHeight + MediaQuery.paddingOf(context).top + 16;
    final tileWidth = (MediaQuery.sizeOf(context).width - 32 - 12) / 2;
    final tileExtent =
        tileWidth * 3 / 4 + 34 + MediaQuery.textScalerOf(context).scale(78);

    return Scaffold(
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
        listener: (context, state) => Toast.showToast(state.errorMessage!),
        builder: (context, state) {
          return RefreshIndicator.adaptive(
            displacement: topPadding,
            triggerMode: RefreshIndicatorTriggerMode.anywhere,
            onRefresh: () async {
              bloc.add(CoinMarketEvent.load());
              await bloc.stream.firstWhere((state) => !state.isLoading);
            },
            child: CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: topPadding)),
                SliverToBoxAdapter(
                  child: BlocBuilder<CoinBalanceCubit, int>(
                    builder:
                        (context, balance) => CoinMarketHero(
                          balance: balance,
                          onCouponsTap:
                              () => context.more.pushCoinCouponsPage(),
                        ),
                  ),
                ),
                if (state.categories.isNotEmpty)
                  SliverPadding(
                    padding: const EdgeInsets.only(top: 20),
                    sliver: SliverToBoxAdapter(
                      child: CoinCategoryBar(
                        categories: state.categories,
                        selected: state.category,
                        onSelect:
                            (category) => bloc.add(
                              CoinMarketEvent.selectCategory(
                                category: category,
                              ),
                            ),
                      ),
                    ),
                  ),
                const SliverToBoxAdapter(child: SizedBox(height: 16)),
                ..._products(context, state, tileExtent),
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

  List<Widget> _products(
    BuildContext context,
    CoinMarketState state,
    double tileExtent,
  ) {
    if (state.products.isEmpty && state.isLoading) {
      return [CoinMarketShimmer(tileExtent: tileExtent)];
    }

    final products = state.visibleProducts;
    if (products.isEmpty) {
      return [
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.only(top: 48),
            child: AppEmptyView(title: context.localization.coinProductsEmpty),
          ),
        ),
      ];
    }

    return [
      SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverGrid.builder(
          itemCount: products.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            mainAxisExtent: tileExtent,
          ),
          itemBuilder: (context, index) {
            final product = products[index];
            return CoinProductCard(
              key: ValueKey(product.id),
              product: product,
              onTap: () async {
                await context.more.pushCoinProductPage(productId: product.id);
                if (context.mounted) {
                  context.read<CoinMarketBloc>().add(CoinMarketEvent.load());
                }
              },
            );
          },
        ),
      ),
    ];
  }
}

import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart' hide Toast;

import '../widgets/coin_guard.dart';
import 'bloc/coin_orders_bloc.dart';
import 'widgets/coin_order_card.dart';

class CoinOrdersPage extends StatelessWidget {
  const CoinOrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinOrdersBloc>();
    final topPadding =
        GradientAppBar.navbarHeight + MediaQuery.paddingOf(context).top + 16;

    return CoinGuard(
      child: Scaffold(
        backgroundColor: context.appColors.background.underlayer,
        extendBodyBehindAppBar: true,
        appBar: GradientAppBar(
          centerTitle: true,
          toolbarHeight: GradientAppBar.navbarHeight,
          widget: Text(
            context.localization.coinMyGifts,
          ).labelLg(color: context.appColors.textIconColor.primary),
        ),
        body: BlocConsumer<CoinOrdersBloc, CoinOrdersState>(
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
                bloc.add(CoinOrdersEvent.load());
                await bloc.stream.firstWhere((state) => !state.isLoading);
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.depth == 0 &&
                      notification.metrics.extentAfter < 600 &&
                      state.hasMore &&
                      !state.isLoadingMore) {
                    bloc.add(CoinOrdersEvent.loadMore());
                  }
                  return false;
                },
                child: CustomScrollView(
                  physics: const BouncingScrollPhysics(
                    parent: AlwaysScrollableScrollPhysics(),
                  ),
                  slivers: [
                    SliverToBoxAdapter(child: SizedBox(height: topPadding)),
                    _body(context, state),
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

  Widget _body(BuildContext context, CoinOrdersState state) {
    if (state.orders.isEmpty && state.isLoading) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverList.separated(
          itemCount: 4,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder:
              (_, __) => const Shimmer.fromDefault(
                child: ShimmerDefaultContainer(height: 88, radius: 20),
              ),
        ),
      );
    }

    if (state.orders.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.only(top: 64),
          child:
              state.loadFailed
                  ? AppEmptyView(
                    title: context.localization.coinGenericError,
                    actionText: context.localization.coinRetry,
                    onAction:
                        () => context.read<CoinOrdersBloc>().add(
                          CoinOrdersEvent.load(),
                        ),
                  )
                  : AppEmptyView(
                    icon: const CoinIcon(size: 64),
                    title: context.localization.coinGiftsEmptyTitle,
                    message: context.localization.coinGiftsEmptyMessage,
                    actionText: context.localization.coinGoToMarket,
                    onAction:
                        () =>
                            context.canPop()
                                ? context.pop()
                                : context.more.pushCoinMarketPage(),
                  ),
        ),
      );
    }

    final orders = state.orders;
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList.separated(
        itemCount: orders.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final order = orders[index];
          return CoinOrderCard(
            key: ValueKey(order.id),
            order: order,
            onTap:
                () => context.more.pushCoinOrderDetailPage(
                  orderId: order.id,
                  order: order,
                ),
          );
        },
      ),
    );
  }
}

import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart' hide Toast;

import '../widgets/coin_gift_image.dart';
import '../widgets/coin_guard.dart';
import 'bloc/coin_product_bloc.dart';
import 'widgets/coin_product_bottom_bar.dart';
import 'widgets/coin_product_summary.dart';
import 'widgets/coin_purchase_success_action.dart';
import 'widgets/coin_purchase_success_sheet.dart';

class CoinProductPage extends StatelessWidget {
  final int productId;

  const CoinProductPage({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinProductBloc>();
    final imageHeight = MediaQuery.sizeOf(context).width * 3 / 4;

    return CoinGuard(
      child: BlocConsumer<CoinProductBloc, CoinProductState>(
        bloc: bloc,
        listenWhen:
            (previous, current) =>
                (current.errorMessage != null &&
                    previous.errorMessage != current.errorMessage) ||
                (current.purchase != null &&
                    previous.purchase != current.purchase),
        listener: (context, state) {
          final purchase = state.purchase;
          if (purchase != null) {
            _onPurchased(context, purchase.order);
            return;
          }
          CoinGuard.showError(context, state.errorMessage!);
        },
        builder: (context, state) {
          final product = state.product;

          return Scaffold(
            backgroundColor: context.appColors.background.underlayer,
            body: Stack(
              children: [
                RefreshIndicator.adaptive(
                  displacement: MediaQuery.paddingOf(context).top + 48,
                  onRefresh: () async {
                    bloc.add(CoinProductEvent.load(productId: productId));
                    await bloc.stream.firstWhere((state) => !state.isLoading);
                  },
                  child: CustomScrollView(
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    slivers: [
                      SliverStack(
                        children: [
                          SliverAppBar(
                            expandedHeight: imageHeight,
                            stretch: true,
                            automaticallyImplyLeading: false,
                            scrolledUnderElevation: 0,
                            elevation: 0,
                            toolbarHeight: 0,
                            collapsedHeight: 0,
                            backgroundColor: Colors.transparent,
                            systemOverlayStyle: context.systemUiOverlyStyle
                                .copyWith(statusBarBrightness: Brightness.dark),
                            flexibleSpace: FlexibleSpaceBar(
                              collapseMode: CollapseMode.parallax,
                              stretchModes: const [StretchMode.zoomBackground],
                              background:
                                  product == null
                                      ? ColoredBox(
                                        color:
                                            context.appColors.fill.quaternary,
                                      )
                                      : CoinGiftImage(
                                        url: product.image,
                                        iconSize: 96,
                                      ),
                            ),
                          ),
                          SliverPositioned.fill(
                            top: 0,
                            bottom: -1,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  height: 24,
                                  decoration: BoxDecoration(
                                    color:
                                        context.appColors.background.elevation1,
                                    borderRadius: const BorderRadius.vertical(
                                      top: Radius.circular(24),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SliverToBoxAdapter(child: _content(context, state)),
                    ],
                  ),
                ),
                Positioned(
                  top: MediaQuery.paddingOf(context).top + 8,
                  left: 16,
                  child: RoundedButton.arrowLeft(
                    onPressed: () => context.pop(),
                  ),
                ),
              ],
            ),
            bottomNavigationBar:
                product == null || state.notFound
                    ? null
                    : CoinProductBottomBar(
                      product: product,
                      isPurchasing: state.isPurchasing,
                      onGet: () => _confirmPurchase(context, product),
                    ),
          );
        },
      ),
    );
  }

  Widget _content(BuildContext context, CoinProductState state) {
    final product = state.product;
    if (product == null || state.notFound) {
      return Container(
        height: 320,
        color: context.appColors.background.elevation1,
        alignment: Alignment.center,
        child: switch (state) {
          CoinProductState(notFound: true) => AppEmptyView(
            icon: const CoinIcon(size: 64),
            title: context.localization.coinNotFound,
            actionText: context.localization.coinGoToMarket,
            onAction: () => context.pop(),
          ),
          CoinProductState(loadFailed: true) => AppEmptyView(
            title: context.localization.coinGenericError,
            actionText: context.localization.coinRetry,
            onAction:
                () => context.read<CoinProductBloc>().add(
                  CoinProductEvent.load(productId: productId),
                ),
          ),
          _ => const LoadingIndicator(size: 32),
        },
      );
    }

    final description = product.description;
    return Column(
      spacing: 8,
      children: [
        Container(
          decoration: BoxDecoration(
            color: context.appColors.background.elevation1,
            borderRadius: const BorderRadius.vertical(
              bottom: Radius.circular(24),
            ),
          ),
          child: CoinProductSummary(product: product),
        ),
        if (description != null)
          Container(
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
                Text(
                  context.localization.coinAboutProduct,
                ).h3(color: context.appColors.textIconColor.primary),
                Text(
                  description,
                ).bodyMd(color: context.appColors.textIconColor.secondary),
              ],
            ),
          ),
        const SizedBox(height: 8),
      ],
    );
  }

  void _confirmPurchase(BuildContext context, CoinProductDetail product) {
    if (!product.canPurchase) return;
    HapticFeedback.lightImpact();
    showActionAlertDialog(
      context,
      title: context.localization.coinPurchaseConfirmTitle,
      message: context.localization.coinPurchaseConfirmMessage(
        product.title,
        CoinAmountText.format(product.price),
      ),
      firstActionText: context.localization.coinConfirm,
      secondActionText: context.localization.cancel,
      onFirstButtonClick:
          () =>
              context.read<CoinProductBloc>().add(CoinProductEvent.purchase()),
    );
  }

  Future<void> _onPurchased(BuildContext context, CoinOrder order) async {
    HapticFeedback.mediumImpact();
    final action = await CoinPurchaseSuccessSheet.show(context, order: order);
    if (!context.mounted) return;

    if (action == CoinPurchaseSuccessAction.showGift) {
      context.more.pushCoinOrderDetailPage(orderId: order.id, order: order);
    }
  }
}

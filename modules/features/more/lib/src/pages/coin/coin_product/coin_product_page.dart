import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:more/src/core/extension.dart';
import 'package:navigation/navigation.dart';
import 'package:shared/shared.dart' hide Toast;

import 'bloc/coin_product_bloc.dart';
import 'widgets/coin_product_bottom_bar.dart';
import 'widgets/coin_product_info.dart';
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

    return BlocConsumer<CoinProductBloc, CoinProductState>(
      bloc: bloc,
      listenWhen:
          (previous, current) =>
              (current.errorMessage != null &&
                  previous.errorMessage != current.errorMessage) ||
              (current.failure != null &&
                  previous.failure != current.failure) ||
              (current.purchased != null &&
                  previous.purchased != current.purchased),
      listener: (context, state) {
        final purchased = state.purchased;
        if (purchased != null && purchased.isNotEmpty) {
          _onPurchased(context, purchased);
          return;
        }
        final failure = state.failure;
        if (failure != null) {
          Toast.showToast(_failureText(context, failure));
          return;
        }
        Toast.showToast(state.errorMessage!);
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
                            background: ColoredBox(
                              color: context.appColors.fill.quaternary,
                              child:
                                  product == null
                                      ? const SizedBox.shrink()
                                      : AppNetworkImage(
                                        product.image,
                                        fit: BoxFit.cover,
                                      ),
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
                child: RoundedButton.arrowLeft(onPressed: () => context.pop()),
              ),
            ],
          ),
          bottomNavigationBar:
              product == null
                  ? null
                  : BlocBuilder<CoinBalanceCubit, int>(
                    builder:
                        (context, balance) => CoinProductBottomBar(
                          product: product,
                          quantity: state.quantity,
                          maxQuantity: state.maxQuantity,
                          total: state.total,
                          balance: balance,
                          isPurchasing: state.isPurchasing,
                          onQuantityChanged:
                              (quantity) => bloc.add(
                                CoinProductEvent.changeQuantity(
                                  quantity: quantity,
                                ),
                              ),
                          onBuy:
                              () => AuthCheck.authCheck(
                                authSuccess:
                                    () => _confirmPurchase(
                                      context,
                                      state,
                                      product,
                                    ),
                                unauthorized: () => context.more.pushAuthPage(),
                              ),
                        ),
                  ),
        );
      },
    );
  }

  Widget _content(BuildContext context, CoinProductState state) {
    final product = state.product;
    if (product == null) {
      return Container(
        height: 320,
        color: context.appColors.background.elevation1,
        alignment: Alignment.center,
        child:
            state.loadFailed
                ? AppEmptyView(
                  title: context.localization.coinProductsEmpty,
                  actionText: context.localization.coinMarketCardAction,
                  onAction:
                      () => context.read<CoinProductBloc>().add(
                        CoinProductEvent.load(productId: productId),
                      ),
                )
                : const LoadingIndicator(size: 32),
      );
    }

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
        CoinProductInfo(product: product),
        const SizedBox(height: 8),
      ],
    );
  }

  void _confirmPurchase(
    BuildContext context,
    CoinProductState state,
    CoinProduct product,
  ) {
    HapticFeedback.lightImpact();
    showActionAlertDialog(
      context,
      title: context.localization.coinPurchaseConfirmTitle,
      message: context.localization.coinPurchaseConfirmMessage(
        product.title,
        state.quantity,
        CoinAmountText.format(state.total),
      ),
      firstActionText: context.localization.coinConfirm,
      secondActionText: context.localization.cancel,
      onFirstButtonClick:
          () =>
              context.read<CoinProductBloc>().add(CoinProductEvent.purchase()),
    );
  }

  Future<void> _onPurchased(
    BuildContext context,
    List<CoinCoupon> purchased,
  ) async {
    HapticFeedback.mediumImpact();
    final action = await CoinPurchaseSuccessSheet.show(context);
    if (!context.mounted) return;

    switch (action) {
      case CoinPurchaseSuccessAction.showCoupon:
        if (purchased.length == 1) {
          context.more.pushCoinCouponDetailPage(coupon: purchased.first);
        } else {
          context.more.pushCoinCouponsPage();
        }
      case CoinPurchaseSuccessAction.continueShopping:
        context.pop();
      case null:
        break;
    }
  }

  String _failureText(
    BuildContext context,
    CoinPurchaseFailure failure,
  ) => switch (failure) {
    CoinPurchaseFailure.insufficientBalance =>
      context.localization.coinErrorInsufficient,
    CoinPurchaseFailure.outOfStock => context.localization.coinErrorOutOfStock,
  };
}

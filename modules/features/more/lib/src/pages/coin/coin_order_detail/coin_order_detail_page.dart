import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

import '../widgets/coin_code_box.dart';
import '../widgets/coin_gift_image.dart';
import '../widgets/coin_guard.dart';
import '../widgets/coin_order_status_chip.dart';
import 'bloc/coin_order_detail_bloc.dart';

class CoinOrderDetailPage extends StatelessWidget {
  final int orderId;

  const CoinOrderDetailPage({super.key, required this.orderId});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinOrderDetailBloc>();
    final colors = context.appColors;
    final topPadding =
        GradientAppBar.navbarHeight + MediaQuery.paddingOf(context).top + 16;

    return CoinGuard(
      child: Scaffold(
        backgroundColor: colors.background.underlayer,
        extendBodyBehindAppBar: true,
        appBar: GradientAppBar(
          centerTitle: true,
          toolbarHeight: GradientAppBar.navbarHeight,
          widget: Text(
            context.localization.coinMyGifts,
          ).labelLg(color: colors.textIconColor.primary),
        ),
        body: BlocConsumer<CoinOrderDetailBloc, CoinOrderDetailState>(
          bloc: bloc,
          listenWhen:
              (previous, current) =>
                  current.errorMessage != null &&
                  previous.errorMessage != current.errorMessage,
          listener:
              (context, state) =>
                  CoinGuard.showError(context, state.errorMessage!),
          builder: (context, state) {
            final order = state.order;
            return RefreshIndicator.adaptive(
              displacement: topPadding,
              onRefresh: () async {
                bloc.add(CoinOrderDetailEvent.load(orderId: orderId));
                await bloc.stream.firstWhere((state) => !state.isLoading);
              },
              child: ListView(
                physics: const BouncingScrollPhysics(
                  parent: AlwaysScrollableScrollPhysics(),
                ),
                padding: EdgeInsets.fromLTRB(
                  16,
                  topPadding,
                  16,
                  MediaQuery.paddingOf(context).bottom + 24,
                ),
                children:
                    order == null || state.notFound
                        ? [_placeholder(context, state)]
                        : _content(context, order),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _placeholder(BuildContext context, CoinOrderDetailState state) {
    return Padding(
      padding: const EdgeInsets.only(top: 64),
      child: switch (state) {
        CoinOrderDetailState(notFound: true) => AppEmptyView(
          icon: const CoinIcon(size: 64),
          title: context.localization.coinNotFound,
        ),
        CoinOrderDetailState(loadFailed: true) => AppEmptyView(
          title: context.localization.coinGenericError,
          actionText: context.localization.coinRetry,
          onAction:
              () => context.read<CoinOrderDetailBloc>().add(
                CoinOrderDetailEvent.load(orderId: orderId),
              ),
        ),
        _ => const Center(child: LoadingIndicator(size: 32)),
      },
    );
  }

  List<Widget> _content(BuildContext context, CoinOrder order) {
    final colors = context.appColors;
    final langCode = Localizations.localeOf(context).languageCode;
    final code = order.code;
    final expiresAt = order.expiresAt;
    final premiumUntil = order.premiumUntil;

    return [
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
              aspectRatio: 16 / 9,
              child: CoinGiftImage(url: order.image, iconSize: 72),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                spacing: 8,
                children: [
                  Row(
                    spacing: 8,
                    children: [
                      CoinOrderStatusChip(status: order.status),
                      Text(
                        context.localization.coinProductType(order.type.name),
                      ).labelSm(color: colors.textIconColor.secondary),
                    ],
                  ),
                  Text(order.title).h2(color: colors.textIconColor.primary),
                  if (order.status == CoinOrderStatus.cancelled)
                    Text(
                      context.localization.coinOrderCancelledNote,
                    ).bodySm(color: colors.colors.orange),
                ],
              ),
            ),
            if (code != null && code.isNotEmpty)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                child: CoinCodeBox(code: code, isActive: order.isActive),
              ),
          ],
        ),
      ),
      const SizedBox(height: 8),
      Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        decoration: BoxDecoration(
          color: colors.background.elevation1,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Column(
          children: [
            if (premiumUntil != null) ...[
              _infoRow(
                context,
                iconPath: Assets.svg.calendarLine.path,
                text: context.localization.coinPremiumUntil(
                  premiumUntil.toFormatDMMMY(langCode),
                ),
              ),
              Divider(height: 1, color: colors.stroke.nonOpaque),
            ],
            if (expiresAt != null) ...[
              _infoRow(
                context,
                iconPath: Assets.svg.iconClock.path,
                text: context.localization.coinValidUntil(
                  expiresAt.toFormatDMMMY(langCode),
                ),
              ),
              Divider(height: 1, color: colors.stroke.nonOpaque),
            ],
            _infoRow(
              context,
              iconPath: Assets.svg.calendarLine.path,
              text: context.localization.coinPurchasedAt,
              trailing: Text(
                order.createdAt.toFormatDMMMY(langCode),
              ).labelMd(color: colors.textIconColor.primary),
            ),
            Divider(height: 1, color: colors.stroke.nonOpaque),
            _infoRow(
              context,
              iconPath: Assets.svg.iconTicket.path,
              text: context.localization.coinPrice,
              trailing: Row(
                mainAxisSize: MainAxisSize.min,
                spacing: 4,
                children: [
                  const CoinIcon(size: 18),
                  CoinAmountText(
                    amount: order.price,
                    animate: false,
                    style: CustomTypography.labelMd.copyWith(
                      color: colors.textIconColor.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ];
  }

  Widget _infoRow(
    BuildContext context, {
    required String iconPath,
    required String text,
    Widget? trailing,
  }) {
    final colors = context.appColors;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        spacing: 12,
        children: [
          iconPath.toSvgImage(
            width: 20,
            height: 20,
            tintColor: colors.textIconColor.secondary,
          ),
          Expanded(
            child: Text(text).bodyMd(color: colors.textIconColor.primary),
          ),
          if (trailing != null) trailing,
        ],
      ),
    );
  }
}

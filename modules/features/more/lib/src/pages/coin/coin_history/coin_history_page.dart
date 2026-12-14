import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

import '../widgets/coin_guard.dart';
import 'bloc/coin_history_bloc.dart';

class CoinHistoryPage extends StatelessWidget {
  const CoinHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    final bloc = context.read<CoinHistoryBloc>();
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
            context.localization.coinHistoryTitle,
          ).labelLg(color: context.appColors.textIconColor.primary),
        ),
        body: BlocConsumer<CoinHistoryBloc, CoinHistoryState>(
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
                bloc.add(CoinHistoryEvent.load());
                await bloc.stream.firstWhere((state) => !state.isLoading);
              },
              child: NotificationListener<ScrollNotification>(
                onNotification: (notification) {
                  if (notification.depth == 0 &&
                      notification.metrics.extentAfter < 600 &&
                      state.hasMore &&
                      !state.isLoadingMore) {
                    bloc.add(CoinHistoryEvent.loadMore());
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

  Widget _body(BuildContext context, CoinHistoryState state) {
    if (state.transactions.isEmpty && state.isLoading) {
      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        sliver: SliverList.separated(
          itemCount: 6,
          separatorBuilder: (_, __) => const SizedBox(height: 8),
          itemBuilder:
              (_, __) => const Shimmer.fromDefault(
                child: ShimmerDefaultContainer(height: 64, radius: 16),
              ),
        ),
      );
    }

    if (state.transactions.isEmpty) {
      return SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.only(top: 64),
          child:
              state.loadFailed
                  ? AppEmptyView(
                    title: context.localization.coinGenericError,
                    actionText: context.localization.coinRetry,
                    onAction:
                        () => context.read<CoinHistoryBloc>().add(
                          CoinHistoryEvent.load(),
                        ),
                  )
                  : AppEmptyView(
                    icon: const CoinIcon(size: 64),
                    title: context.localization.coinHistoryEmptyTitle,
                    message: context.localization.coinHistoryEmptyMessage,
                  ),
        ),
      );
    }

    final transactions = state.transactions;
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverList.builder(
        itemCount: transactions.length,
        itemBuilder: (context, index) {
          final transaction = transactions[index];
          final previous = index == 0 ? null : transactions[index - 1];
          final showHeader =
              previous == null ||
              !_isSameDay(previous.createdAt, transaction.createdAt);
          final isLastOfDay =
              index == transactions.length - 1 ||
              !_isSameDay(
                transactions[index + 1].createdAt,
                transaction.createdAt,
              );
          return Column(
            key: ValueKey(transaction.id),
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (showHeader) _dayHeader(context, transaction.createdAt),
              _tile(
                context,
                transaction,
                isFirst: showHeader,
                isLast: isLastOfDay,
              ),
            ],
          );
        },
      ),
    );
  }

  bool _isSameDay(DateTime a, DateTime b) =>
      a.year == b.year && a.month == b.month && a.day == b.day;

  Widget _dayHeader(BuildContext context, DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final day = DateTime(date.year, date.month, date.day);
    final langCode = Localizations.localeOf(context).languageCode;
    final label = switch (today.difference(day).inDays) {
      0 => context.localization.coinToday,
      1 => context.localization.coinYesterday,
      _ => date.toFormatDMMMY(langCode),
    };
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 16, 4, 8),
      child: Text(
        label,
      ).labelMd(color: context.appColors.textIconColor.secondary),
    );
  }

  Widget _tile(
    BuildContext context,
    CoinTransaction transaction, {
    required bool isFirst,
    required bool isLast,
  }) {
    final colors = context.appColors;
    final accent =
        transaction.isIncome ? colors.colors.green : colors.colors.red;
    final background =
        transaction.isIncome ? colors.nonOpaque.green : colors.nonOpaque.red;
    final description = transaction.description;
    final sign = transaction.points > 0 ? "+" : "";

    return Container(
      padding: const EdgeInsets.fromLTRB(12, 12, 16, 12),
      decoration: BoxDecoration(
        color: colors.background.elevation1,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(isFirst ? 20 : 0),
          bottom: Radius.circular(isLast ? 20 : 0),
        ),
        border:
            isLast
                ? null
                : Border(
                  bottom: BorderSide(
                    color: colors.stroke.nonOpaque,
                    width: 0.5,
                  ),
                ),
      ),
      child: Row(
        spacing: 12,
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
            ),
            child: Icon(_icon(transaction.type), size: 20, color: accent),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  transaction.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ).labelMd(color: colors.textIconColor.primary),
                Text(
                  [
                    if (description != null) description,
                    DateFormat("HH:mm").format(transaction.createdAt),
                  ].join(" · "),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ).bodySm(color: colors.textIconColor.tertiary),
              ],
            ),
          ),
          Text(
            "$sign${CoinAmountText.format(transaction.points)}",
            style: CustomTypography.labelLg.copyWith(
              color: accent,
              fontFeatures: const [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );
  }

  IconData _icon(CoinTransactionType type) => switch (type) {
    CoinTransactionType.earn => Icons.add_rounded,
    CoinTransactionType.spend => Icons.redeem_rounded,
    CoinTransactionType.earnReversal => Icons.undo_rounded,
    CoinTransactionType.refund => Icons.replay_rounded,
    CoinTransactionType.adjustment => Icons.tune_rounded,
  };
}

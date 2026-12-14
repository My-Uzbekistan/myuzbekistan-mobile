import 'package:component_res/component_res.dart';
import 'package:domain/domain.dart';
import 'package:flutter/material.dart';
import 'package:more/src/core/extension.dart';

class CoinPartnersSection extends StatelessWidget {
  final List<CoinPartner> partners;

  const CoinPartnersSection({super.key, required this.partners});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 12,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.localization.coinPartnersTitle,
                ).h3(color: colors.textIconColor.primary),
              ),
              BounceTap(
                onTap: () => _showAll(context),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Text(
                    context.localization.coinPartnersAll,
                  ).labelMd(color: colors.brandSeaBlue),
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          height: MediaQuery.textScalerOf(context).scale(58) + 24,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: partners.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder:
                (context, index) => SizedBox(
                  width: 232,
                  child: _partnerTile(context, partners[index]),
                ),
          ),
        ),
      ],
    );
  }

  Widget _partnerTile(BuildContext context, CoinPartner partner) {
    final colors = context.appColors;
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.background.elevation1,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        spacing: 10,
        children: [
          _logo(context, partner, 40),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              spacing: 2,
              children: [
                Text(
                  partner.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ).labelMd(color: colors.textIconColor.primary),
                Text(
                  partner.rate,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ).bodyXsm(color: colors.textIconColor.secondary),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _logo(BuildContext context, CoinPartner partner, double size) {
    final logo = partner.logo;
    return ClipOval(
      child: SizedBox.square(
        dimension: size,
        child: ColoredBox(
          color: context.appColors.fill.quaternary,
          child:
              logo == null || logo.isEmpty
                  ? Center(
                    child: Text(
                      partner.name.isEmpty ? "" : partner.name.characters.first,
                    ).labelMd(color: context.appColors.textIconColor.secondary),
                  )
                  : AppNetworkImage(logo, fit: BoxFit.cover),
        ),
      ),
    );
  }

  void _showAll(BuildContext context) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: true,
      backgroundColor: context.appColors.background.elevation1,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:
          (context) => DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.6,
            minChildSize: 0.4,
            maxChildSize: 0.92,
            builder:
                (context, controller) => _partnersSheet(context, controller),
          ),
    );
  }

  Widget _partnersSheet(BuildContext context, ScrollController controller) {
    final colors = context.appColors;
    return Column(
      children: [
        const SizedBox(height: 8),
        const SheetGrabber(),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              context.localization.coinPartnersTitle,
            ).h3(color: colors.textIconColor.primary),
          ),
        ),
        Expanded(
          child: ListView.separated(
            controller: controller,
            padding: EdgeInsets.fromLTRB(
              16,
              8,
              16,
              MediaQuery.paddingOf(context).bottom + 16,
            ),
            itemCount: partners.length,
            separatorBuilder:
                (_, __) => Divider(height: 1, color: colors.stroke.nonOpaque),
            itemBuilder: (context, index) {
              final partner = partners[index];
              final minAmount = partner.minAmount;
              return Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Row(
                  spacing: 12,
                  children: [
                    _logo(context, partner, 44),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        spacing: 2,
                        children: [
                          Text(
                            partner.name,
                          ).labelMd(color: colors.textIconColor.primary),
                          Text(
                            partner.rate,
                          ).bodySm(color: colors.textIconColor.secondary),
                          if (minAmount != null && minAmount > 0)
                            Text(
                              context.localization.coinPartnerMinAmount(
                                CoinAmountText.format(minAmount),
                              ),
                            ).bodyXsm(color: colors.textIconColor.tertiary),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}

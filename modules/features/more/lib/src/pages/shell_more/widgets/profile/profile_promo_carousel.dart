import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:shared/shared.dart';

class ProfilePromoCarousel extends HookWidget {
  final List<Widget> pages;

  const ProfilePromoCarousel({super.key, required this.pages});

  @override
  Widget build(BuildContext context) {
    final controller = usePageController();
    final height = 72 + MediaQuery.textScalerOf(context).scale(40);

    if (pages.isEmpty) return const SizedBox.shrink();

    if (pages.length == 1) {
      return SizedBox(height: height, child: pages.first);
    }

    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 10,
      children: [
        SizedBox(
          height: height,
          child: PageView.builder(
            controller: controller,
            itemCount: pages.length,
            itemBuilder:
                (context, index) => RepaintBoundary(child: pages[index]),
          ),
        ),
        _Dots(controller: controller, count: pages.length),
      ],
    );
  }
}

class _Dots extends StatelessWidget {
  final PageController controller;
  final int count;

  const _Dots({required this.controller, required this.count});

  @override
  Widget build(BuildContext context) {
    final active = context.appColors.textIconColor.primary;
    final inactive = context.appColors.fill.tertiary;

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final page =
            controller.hasClients && controller.position.haveDimensions
                ? controller.page ?? 0
                : controller.initialPage.toDouble();
        return Row(
          mainAxisSize: MainAxisSize.min,
          spacing: 6,
          children: List.generate(count, (index) {
            final progress = (1 - (page - index).abs()).clamp(0.0, 1.0);
            return Container(
              width: 6 + 12 * progress,
              height: 6,
              decoration: BoxDecoration(
                color: Color.lerp(inactive, active, progress),
                borderRadius: BorderRadius.circular(3),
              ),
            );
          }),
        );
      },
    );
  }
}

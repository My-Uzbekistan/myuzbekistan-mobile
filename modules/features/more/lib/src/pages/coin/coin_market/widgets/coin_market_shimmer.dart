import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';

class CoinMarketShimmer extends StatelessWidget {
  final int crossAxisCount;
  final double tileExtent;

  const CoinMarketShimmer({
    super.key,
    required this.crossAxisCount,
    required this.tileExtent,
  });

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid.builder(
        itemCount: crossAxisCount * 3,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: crossAxisCount,
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          mainAxisExtent: tileExtent,
        ),
        itemBuilder:
            (context, index) => Shimmer.fromDefault(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  AspectRatio(
                    aspectRatio: 4 / 3,
                    child: ShimmerDefaultContainer(
                      height: double.infinity,
                      radius: 20,
                    ),
                  ),
                  SizedBox(height: 12),
                  ShimmerDefaultContainer(height: 16, radius: 6),
                  SizedBox(height: 6),
                  ShimmerDefaultContainer(height: 16, width: 96, radius: 6),
                  Spacer(),
                  ShimmerDefaultContainer(height: 20, width: 72, radius: 6),
                ],
              ),
            ),
      ),
    );
  }
}

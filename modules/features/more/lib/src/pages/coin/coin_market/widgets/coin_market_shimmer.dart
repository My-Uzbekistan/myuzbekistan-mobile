import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';

class CoinMarketShimmer extends StatelessWidget {
  final double tileExtent;

  const CoinMarketShimmer({super.key, required this.tileExtent});

  @override
  Widget build(BuildContext context) {
    return SliverPadding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      sliver: SliverGrid.builder(
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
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
                  ShimmerDefaultContainer(height: 12, width: 80, radius: 6),
                  SizedBox(height: 8),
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

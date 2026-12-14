import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';

class CoinGiftImage extends StatelessWidget {
  final String? url;
  final double iconSize;

  const CoinGiftImage({super.key, required this.url, this.iconSize = 40});

  @override
  Widget build(BuildContext context) {
    final url = this.url;
    return ColoredBox(
      color: context.appColors.fill.quaternary,
      child:
          url == null || url.isEmpty
              ? Center(child: CoinIcon(size: iconSize))
              : AppNetworkImage(url, fit: BoxFit.cover),
    );
  }
}

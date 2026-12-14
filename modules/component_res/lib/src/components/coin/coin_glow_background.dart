import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';

class CoinGlowBackground extends StatelessWidget {
  const CoinGlowBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final accent = context.appColors.accent;
    return RepaintBoundary(
      child: CustomPaint(
        painter: _CoinGlowPainter(glow: accent.coinGlow, gold: accent.coin),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _CoinGlowPainter extends CustomPainter {
  final Color glow;
  final Color gold;

  const _CoinGlowPainter({required this.glow, required this.gold});

  @override
  void paint(Canvas canvas, Size size) {
    canvas.drawCircle(
      Offset(size.width * 0.8, size.height + 8),
      84,
      Paint()
        ..color = glow
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 36),
    );
    canvas.drawCircle(
      Offset(size.width * 0.08, -16),
      56,
      Paint()
        ..color = gold.withValues(alpha: 0.35)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 32),
    );
  }

  @override
  bool shouldRepaint(_CoinGlowPainter oldDelegate) =>
      oldDelegate.glow != glow || oldDelegate.gold != gold;
}

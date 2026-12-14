import 'dart:async';

import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:more/src/core/extension.dart';
import 'package:shared/shared.dart' hide Toast;

class CoinCodeBox extends HookWidget {
  final String code;
  final bool isActive;

  const CoinCodeBox({super.key, required this.code, this.isActive = true});

  @override
  Widget build(BuildContext context) {
    final colors = context.appColors;
    final copied = useState(false);
    final timer = useRef<Timer?>(null);
    useEffect(() => () => timer.value?.cancel(), const []);

    void copy() {
      Clipboard.setData(ClipboardData(text: code));
      HapticFeedback.lightImpact();
      Toast.showToast(context.localization.coinCopied);
      copied.value = true;
      timer.value?.cancel();
      timer.value = Timer(
        const Duration(seconds: 2),
        () => copied.value = false,
      );
    }

    final accent =
        isActive ? colors.brandSeaBlue : colors.textIconColor.tertiary;

    return Semantics(
      button: true,
      label: context.localization.coinPromoCode,
      value: code,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: copy,
        child: CustomPaint(
          painter: _DashedBorderPainter(color: accent),
          child: Container(
            padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
            decoration: BoxDecoration(
              color: accent.withValues(alpha: 0.06),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    spacing: 2,
                    children: [
                      Text(
                        context.localization.coinPromoCode,
                      ).bodyXsm(color: colors.textIconColor.secondary),
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        alignment: Alignment.centerLeft,
                        child: SelectableText(
                          code,
                          maxLines: 1,
                          style: CustomTypography.H2.copyWith(
                            color: colors.textIconColor.primary,
                            letterSpacing: 1.5,
                            fontFeatures: const [FontFeature.tabularFigures()],
                            decoration:
                                isActive ? null : TextDecoration.lineThrough,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 200),
                  transitionBuilder:
                      (child, animation) =>
                          ScaleTransition(scale: animation, child: child),
                  child: Container(
                    key: ValueKey(copied.value),
                    height: 36,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    decoration: BoxDecoration(
                      color: copied.value ? colors.colors.green : accent,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      spacing: 6,
                      children: [
                        Icon(
                          copied.value
                              ? Icons.check_rounded
                              : Icons.copy_rounded,
                          size: 16,
                          color: colors.static.white,
                        ),
                        Text(
                          context.localization.coinCopy,
                        ).labelSm(color: colors.static.white),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;

  const _DashedBorderPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final path =
        Path()..addRRect(
          RRect.fromRectAndRadius(
            Offset.zero & size,
            const Radius.circular(16),
          ).deflate(0.75),
        );
    final paint =
        Paint()
          ..color = color.withValues(alpha: 0.6)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5;

    for (final metric in path.computeMetrics()) {
      var distance = 0.0;
      while (distance < metric.length) {
        canvas.drawPath(metric.extractPath(distance, distance + 6), paint);
        distance += 10;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter oldDelegate) =>
      oldDelegate.color != color;
}

import 'package:flutter/material.dart';

class CoinAmountText extends StatelessWidget {
  const CoinAmountText({
    super.key,
    required this.amount,
    required this.style,
    this.animate = true,
  });

  final int amount;
  final TextStyle style;
  final bool animate;

  static String format(int amount) {
    final digits = amount.abs().toString();
    final buffer = StringBuffer(amount < 0 ? "-" : "");
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) buffer.write(" ");
      buffer.write(digits[i]);
    }
    return buffer.toString();
  }

  @override
  Widget build(BuildContext context) {
    final textStyle = style.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );
    if (!animate) return Text(format(amount), maxLines: 1, style: textStyle);

    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: amount, end: amount),
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeOutCubic,
      builder: (context, value, _) =>
          Text(format(value), maxLines: 1, style: textStyle),
    );
  }
}

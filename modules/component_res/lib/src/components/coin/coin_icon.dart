import 'dart:async';
import 'dart:math' as math;

import 'package:component_res/component_res.dart';
import 'package:flutter/material.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:rive/rive.dart' as rive;

class CoinIcon extends HookWidget {
  const CoinIcon({super.key, this.size = 20, this.animated = false});

  final double size;
  final bool animated;

  static Future<rive.File?>? _file;

  static Future<rive.File?> _load() => _file ??= () async {
        try {
          await rive.RiveNative.init();
          return await rive.File.asset(
            Assets.rive.coinSpin,
            riveFactory: rive.Factory.flutter,
          );
        } catch (_) {
          return null;
        }
      }();

  @override
  Widget build(BuildContext context) {
    final file = useFuture(useMemoized(_load)).data;
    return RepaintBoundary(
      child: SizedBox.square(
        dimension: size,
        child: file == null
            ? _fallback(context)
            : _CoinSpin(
                file: file,
                animate: animated && !MediaQuery.disableAnimationsOf(context),
              ),
      ),
    );
  }

  Widget _fallback(BuildContext context) {
    final accent = context.appColors.accent;
    return CustomPaint(
      painter: _CoinPainter(
        light: accent.coinLight,
        base: accent.coin,
        dark: accent.coinDark,
        shine: context.appColors.static.white,
      ),
    );
  }
}

class _CoinSpin extends HookWidget {
  const _CoinSpin({required this.file, required this.animate});

  final rive.File file;
  final bool animate;

  @override
  Widget build(BuildContext context) {
    final scene = useMemoized(
      () => (file.defaultArtboard(), _CoinSpinPainter(animate)),
      [file],
    );
    final (artboard, painter) = scene;
    useEffect(
      () => () {
        painter.dispose();
        artboard?.dispose();
      },
      [scene],
    );
    painter.animate = animate;
    if (artboard == null) return const SizedBox.shrink();
    return rive.RiveArtboardWidget(artboard: artboard, painter: painter);
  }
}

final class _CoinSpinPainter extends rive.BasicArtboardPainter {
  _CoinSpinPainter(this._animate) : super(fit: rive.Fit.contain);

  rive.Animation? _spin;
  Timer? _pause;
  double _played = 0;
  bool _animate;

  set animate(bool value) {
    if (_animate == value) return;
    _animate = value;
    _pause?.cancel();
    _played = 0;
    _spin
      ?..time = 0
      ..advanceAndApply(0);
    notifyListeners();
  }

  @override
  void artboardChanged(rive.Artboard artboard) {
    super.artboardChanged(artboard);
    _spin?.dispose();
    _spin = artboard.animationNamed('Spin') ?? artboard.animationAt(0);
    _played = 0;
    _spin
      ?..time = 0
      ..advanceAndApply(0);
    notifyListeners();
  }

  @override
  bool advance(double elapsedSeconds) {
    final spin = _spin;
    if (spin == null || !_animate || _pause != null) return false;
    _played = math.min(_played + elapsedSeconds, spin.duration);
    spin
      ..time = _played
      ..advanceAndApply(0);
    if (_played < spin.duration) return true;
    _pause = Timer(const Duration(minutes: 1), _replay);
    return false;
  }

  void _replay() {
    _pause = null;
    _played = 0;
    notifyListeners();
  }

  @override
  void dispose() {
    _pause?.cancel();
    _pause = null;
    _spin?.dispose();
    _spin = null;
    super.dispose();
  }
}

class _CoinPainter extends CustomPainter {
  const _CoinPainter({
    required this.light,
    required this.base,
    required this.dark,
    required this.shine,
  });

  final Color light;
  final Color base;
  final Color dark;
  final Color shine;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2;
    final center = size.center(Offset.zero);
    final bounds = Rect.fromCircle(center: center, radius: radius);

    canvas.drawCircle(center, radius, Paint()..color = dark);
    canvas.drawCircle(
      center.translate(0, -radius * 0.06),
      radius * 0.94,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [light, base, dark],
          stops: const [0, 0.55, 1],
        ).createShader(bounds),
    );
    canvas.drawCircle(
      center,
      radius * 0.7,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = radius * 0.09
        ..color = dark.withValues(alpha: 0.45),
    );
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius * 0.8),
      math.pi * 1.05,
      math.pi * 0.45,
      false,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeCap = StrokeCap.round
        ..strokeWidth = radius * 0.1
        ..color = shine.withValues(alpha: 0.55),
    );
    canvas.drawPath(_sparkle(center, radius * 0.42), Paint()..color = shine);
  }

  Path _sparkle(Offset center, double r) {
    final inner = r * 0.32;
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final angle = -math.pi / 2 + i * math.pi / 4;
      final length = i.isEven ? r : inner;
      final point = center + Offset(math.cos(angle), math.sin(angle)) * length;
      i == 0
          ? path.moveTo(point.dx, point.dy)
          : path.lineTo(point.dx, point.dy);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(_CoinPainter oldDelegate) =>
      oldDelegate.light != light ||
      oldDelegate.base != base ||
      oldDelegate.dark != dark ||
      oldDelegate.shine != shine;
}

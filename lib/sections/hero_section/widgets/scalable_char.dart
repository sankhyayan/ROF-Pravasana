import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A single character that smoothly scales based on mouse proximity.
class ScalableChar extends StatelessWidget {
  const ScalableChar({
    super.key,
    required this.char,
    required this.style,
    required this.center,
    required this.mouseLocal,
  });

  final String char;
  final TextStyle? style;
  final Offset center;
  final Offset? mouseLocal;

  double _computeScale(BuildContext context) {
    if (mouseLocal == null) return 1.0;

    final d = (mouseLocal! - center).distance;
    final baseFont = style?.fontSize ??
        Theme.of(context).textTheme.displaySmall?.fontSize ??
        36.0;

    final radius = baseFont * 2.0;
    final sigma = radius * 0.3;
    const boost = 0.3;

    if (d >= radius) return 1.0;

    final factor = math.exp(-(d * d) / (2 * sigma * sigma));
    return (1.0 + boost * factor).clamp(1.0, 1.6);
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _computeScale(context),
      duration: const Duration(milliseconds: 200),
      curve: Curves.easeOut,
      child: Text(char, style: style),
    );
  }
}

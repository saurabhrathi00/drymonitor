import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/theme_ext.dart';

class HumidityIndicator extends StatelessWidget {
  final double value;
  final Color color;

  const HumidityIndicator({
    super.key,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 48,
      height: 48,
      child: CustomPaint(
        painter: _IndicatorPainter(
          value: value,
          color: color,
          bgColor: context.isDark ? context.surfaceVariant : const Color(0xFFE0E0E0),
        ),
      ),
    );
  }
}

class _IndicatorPainter extends CustomPainter {
  final double value;
  final Color color;
  final Color bgColor;

  _IndicatorPainter({required this.value, required this.color, required this.bgColor});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 4;

    final bgPaint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);

    final progressPaint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * value,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_IndicatorPainter old) =>
      old.value != value || old.color != color;
}

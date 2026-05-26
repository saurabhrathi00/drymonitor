import 'dart:math';

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/theme_ext.dart';

class ProgressRing extends StatelessWidget {
  final int progress;

  const ProgressRing({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDark;
    return SizedBox(
      width: 150,
      height: 150,
      child: CustomPaint(
        painter: _RingPainter(
          progress / 100,
          ringColor: isDark ? AppColors.darkPrimary : AppColors.primary,
          bgColor: isDark ? AppColors.darkSurfaceVariant : AppColors.progressBackground,
          glowColor: (isDark ? AppColors.darkPrimary : AppColors.primary).withValues(alpha: 0.25),
        ),
        child: Center(
          child: Text(
            '$progress%',
            style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                  fontSize: 38,
                  fontWeight: FontWeight.w800,
                  color: context.primaryColor,
                  shadows: [
                    Shadow(
                      color: context.primaryColor.withValues(alpha: 0.3),
                      blurRadius: 10,
                    ),
                  ],
                ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double fraction;
  final Color ringColor;
  final Color bgColor;
  final Color glowColor;

  _RingPainter(this.fraction, {
    required this.ringColor,
    required this.bgColor,
    required this.glowColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;
    const strokeWidth = 12.0;

    final bgPaint = Paint()
      ..color = bgColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, bgPaint);

    // Glow
    final glowPaint = Paint()
      ..color = glowColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth + 6
      ..strokeCap = StrokeCap.round
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8);
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * fraction,
      false,
      glowPaint,
    );

    final progressPaint = Paint()
      ..color = ringColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      -pi / 2,
      2 * pi * fraction,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(_RingPainter oldDelegate) =>
      oldDelegate.fraction != fraction || oldDelegate.ringColor != ringColor;
}

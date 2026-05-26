import 'package:flutter/material.dart';

import '../../../core/theme/theme_ext.dart';

class WindText extends StatefulWidget {
  const WindText({super.key});

  @override
  State<WindText> createState() => _WindTextState();
}

class _WindTextState extends State<WindText> with SingleTickerProviderStateMixin {
  bool _hovering = false;
  late final AnimationController _windController;

  @override
  void initState() {
    super.initState();
    _windController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );
  }

  @override
  void dispose() {
    _windController.dispose();
    super.dispose();
  }

  void _onHoverStart() {
    setState(() => _hovering = true);
    _windController.forward(from: 0);
  }

  void _onHoverEnd() {
    setState(() => _hovering = false);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHoverStart(),
      onExit: (_) => _onHoverEnd(),
      child: GestureDetector(
        onTapDown: (_) => _onHoverStart(),
        onTapUp: (_) => _onHoverEnd(),
        onTapCancel: () => _onHoverEnd(),
        child: ListenableBuilder(
          listenable: _windController,
          builder: (context, child) {
            final progress = _windController.value;
            return ShaderMask(
              shaderCallback: (bounds) {
                return LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.white,
                    Colors.white.withValues(alpha: _hovering ? 0.35 : 1.0),
                    Colors.white,
                  ],
                  stops: [
                    (progress - 0.3).clamp(0.0, 1.0),
                    progress,
                    (progress + 0.3).clamp(0.0, 1.0),
                  ],
                ).createShader(bounds);
              },
              blendMode: BlendMode.modulate,
              child: child!,
            );
          },
          child: RichText(
            textAlign: TextAlign.center,
            text: TextSpan(
              style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 18),
              children: [
                TextSpan(
                  text: 'AC DRYNESS\n',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: context.textPrimary,
                    height: 1.2,
                  ),
                ),
                TextSpan(
                  text: 'CHECK',
                  style: TextStyle(
                    fontWeight: FontWeight.w800,
                    color: context.primaryColor,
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

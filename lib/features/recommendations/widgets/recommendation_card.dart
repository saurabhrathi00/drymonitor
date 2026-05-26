import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../core/theme/theme_ext.dart';
import '../../../core/utils/page_transitions.dart';
import '../../../models/recommendation.dart';
import '../recommendation_detail_screen.dart';

class RecommendationCard extends StatefulWidget {
  final Recommendation recommendation;

  const RecommendationCard({super.key, required this.recommendation});

  @override
  State<RecommendationCard> createState() => _RecommendationCardState();
}

class _RecommendationCardState extends State<RecommendationCard>
    with SingleTickerProviderStateMixin {
  bool _hovering = false;
  late final AnimationController _iconController;

  @override
  void initState() {
    super.initState();
    _iconController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 400),
    );
  }

  @override
  void dispose() {
    _iconController.dispose();
    super.dispose();
  }

  void _onHoverStart() {
    setState(() => _hovering = true);
    _iconController.forward(from: 0);
  }

  void _onHoverEnd() {
    setState(() => _hovering = false);
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHoverStart(),
      onExit: (_) => _onHoverEnd(),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: () {
          Navigator.of(context).push(
            SlideUpRoute(page: RecommendationDetailScreen(
              recommendation: widget.recommendation,
            )),
          );
        },
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: context.surface,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: context.cardBorder),
            boxShadow: [
              BoxShadow(
                color: context.cardShadowColor,
                blurRadius: 10,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Row(
            children: [
              AnimatedBuilder(
                animation: _iconController,
                builder: (context, child) {
                  final bounce = _iconController.isAnimating
                      ? Curves.elasticOut.transform(_iconController.value)
                      : 1.0;
                  return Transform.scale(
                    scale: 0.85 + 0.15 * bounce,
                    child: Transform.rotate(
                      angle: _iconController.isAnimating
                          ? (1 - _iconController.value) * 0.15
                          : 0,
                      child: child,
                    ),
                  );
                },
                child: Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    color: context.iconBg,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(
                    widget.recommendation.icon,
                    color: context.primaryColor,
                    size: 20,
                  ),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.recommendation.title,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                            fontSize: 13,
                            color: context.textPrimary,
                          ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      widget.recommendation.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: context.textSecondary,
                            fontSize: 12,
                          ),
                    ),
                  ],
                ),
              ),
              AnimatedRotation(
                turns: _hovering ? 0.0 : 0.0,
                duration: const Duration(milliseconds: 200),
                child: AnimatedSlide(
                  offset: _hovering ? const Offset(0.15, 0) : Offset.zero,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  child: Icon(
                    Iconsax.arrow_right_3,
                    color: _hovering ? context.primaryColor : context.textTertiary,
                    size: 18,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AnimatedBuilder extends AnimatedWidget {
  final Widget? child;
  final Widget Function(BuildContext, Widget?) builder;

  const AnimatedBuilder({
    super.key,
    required Animation<double> animation,
    required this.builder,
    this.child,
  }) : super(listenable: animation);

  @override
  Widget build(BuildContext context) {
    return builder(context, child);
  }
}

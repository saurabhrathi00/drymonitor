import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/theme_ext.dart';
import '../../core/widgets/animated_icon_button.dart';
import '../../models/dryness_result.dart';
import '../../models/recommendation.dart';
import '../../providers/providers.dart';
import 'widgets/feeling_selector.dart';
import 'widgets/recommendation_card.dart';

class RecommendationsScreen extends ConsumerWidget {
  const RecommendationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final result = ref.watch(analysisProvider).result;
    if (result == null) return const SizedBox.shrink();

    final recommendations = switch (result.level) {
      DrynessLevel.high => Recommendation.forDryState(),
      DrynessLevel.moderate => Recommendation.forModerateState(),
      DrynessLevel.good => Recommendation.forGoodState(),
    };

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  AnimatedIconButton(
                    icon: Iconsax.arrow_left_2,
                    color: context.textPrimary,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                  const SizedBox(width: 14),
                  Text(
                    AppStrings.recommendations,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 300.ms)
                .slideY(begin: -0.1, end: 0, duration: 300.ms),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      AppStrings.whatYouCanDo,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700, fontSize: 15),
                    )
                        .animate()
                        .fadeIn(duration: 300.ms, delay: 100.ms),

                    const SizedBox(height: 14),

                    ...recommendations.asMap().entries.map(
                      (e) => Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _HoverCard(
                          child: RecommendationCard(recommendation: e.value),
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 400.ms, delay: (200 + e.key * 80).ms)
                          .slideX(begin: 0.08, end: 0, duration: 400.ms),
                    ),

                    const SizedBox(height: 24),

                    const FeelingSelector()
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 600.ms)
                        .slideY(begin: 0.1, end: 0, duration: 500.ms),

                    const SizedBox(height: 32),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HoverCard extends StatefulWidget {
  final Widget child;
  const _HoverCard({required this.child});

  @override
  State<_HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<_HoverCard> {
  bool _hovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: AnimatedScale(
        scale: _hovering ? 1.02 : 1.0,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOutCubic,
        child: widget.child,
      ),
    );
  }
}

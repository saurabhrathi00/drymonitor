import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../core/theme/theme_ext.dart';
import '../../core/widgets/animated_icon_button.dart';
import '../../models/recommendation.dart';

class RecommendationDetailScreen extends StatelessWidget {
  final Recommendation recommendation;

  const RecommendationDetailScreen({super.key, required this.recommendation});

  @override
  Widget build(BuildContext context) {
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
                  Expanded(
                    child: Text(
                      recommendation.title,
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.w700, fontSize: 17),
                    ),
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

                    // Hero card
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: context.primaryColor.withValues(alpha: 0.08),
                        borderRadius: BorderRadius.circular(20),
                        border: Border.all(
                          color: context.primaryColor.withValues(alpha: 0.15),
                        ),
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 52,
                            height: 52,
                            decoration: BoxDecoration(
                              color: context.iconBg,
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Icon(
                              recommendation.icon,
                              color: context.primaryColor,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  recommendation.title,
                                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                        fontWeight: FontWeight.w800,
                                        fontSize: 16,
                                        color: context.textPrimary,
                                      ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  recommendation.description,
                                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                        color: context.textSecondary,
                                        fontSize: 13,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 100.ms)
                        .slideY(begin: 0.05, end: 0, duration: 400.ms),

                    const SizedBox(height: 28),

                    // Steps
                    if (recommendation.steps.isNotEmpty) ...[
                      _SectionTitle(title: 'How to do it'),
                      const SizedBox(height: 12),
                      ...recommendation.steps.asMap().entries.map(
                        (e) => _StepCard(
                          index: e.key + 1,
                          step: e.value,
                        )
                            .animate()
                            .fadeIn(duration: 400.ms, delay: (200 + e.key * 80).ms)
                            .slideX(begin: 0.06, end: 0, duration: 400.ms),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Advantages
                    if (recommendation.advantages.isNotEmpty) ...[
                      _SectionTitle(title: 'Advantages'),
                      const SizedBox(height: 12),
                      ...recommendation.advantages.asMap().entries.map(
                        (e) => _BulletItem(
                          text: e.value,
                          icon: Iconsax.tick_circle,
                          color: context.primaryColor,
                        )
                            .animate()
                            .fadeIn(duration: 300.ms, delay: (500 + e.key * 80).ms),
                      ),
                      const SizedBox(height: 24),
                    ],

                    // Precautions
                    if (recommendation.precautions.isNotEmpty) ...[
                      _SectionTitle(title: 'Precautions'),
                      const SizedBox(height: 12),
                      ...recommendation.precautions.asMap().entries.map(
                        (e) => _BulletItem(
                          text: e.value,
                          icon: Iconsax.warning_2,
                          color: const Color(0xFFE57373),
                        )
                            .animate()
                            .fadeIn(duration: 300.ms, delay: (700 + e.key * 80).ms),
                      ),
                    ],

                    const SizedBox(height: 40),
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

class _SectionTitle extends StatelessWidget {
  final String title;
  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w700,
            fontSize: 15,
            color: context.textPrimary,
          ),
    );
  }
}

class _StepCard extends StatelessWidget {
  final int index;
  final RecommendationStep step;

  const _StepCard({required this.index, required this.step});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Container(
        padding: const EdgeInsets.all(16),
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                color: context.primaryColor.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '$index',
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                    color: context.primaryColor,
                  ),
                ),
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    step.title,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          fontSize: 13,
                          color: context.textPrimary,
                        ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    step.detail,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: context.textSecondary,
                          fontSize: 12,
                          height: 1.5,
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _BulletItem extends StatelessWidget {
  final String text;
  final IconData icon;
  final Color color;

  const _BulletItem({
    required this.text,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 22,
            height: 22,
            margin: const EdgeInsets.only(top: 1),
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(7),
            ),
            child: Icon(icon, size: 12, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: context.textSecondary,
                    fontSize: 12,
                    height: 1.5,
                  ),
            ),
          ),
        ],
      ),
    );
  }
}

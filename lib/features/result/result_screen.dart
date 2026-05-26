import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';
import 'package:share_plus/share_plus.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_ext.dart';
import '../../core/utils/page_transitions.dart';
import '../../core/widgets/animated_icon_button.dart';
import '../../models/dryness_result.dart';
import '../../providers/providers.dart';
import '../recommendations/recommendations_screen.dart';
import 'widgets/desert_scene.dart';
import 'widgets/forest_scene.dart';
import 'widgets/humidity_indicator.dart';
import 'widgets/symptom_chip.dart';

class ResultScreen extends ConsumerStatefulWidget {
  const ResultScreen({super.key});

  @override
  ConsumerState<ResultScreen> createState() => _ResultScreenState();
}

class _ResultScreenState extends ConsumerState<ResultScreen> {
  bool _isSharing = false;

  @override
  Widget build(BuildContext context) {
    final analysis = ref.watch(analysisProvider);
    final result = analysis.result;

    if (result == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final isDry = result.level == DrynessLevel.high;
    final isModerate = result.level == DrynessLevel.moderate;
    final statusColor = isDry
        ? AppColors.dryPrimary
        : isModerate
            ? AppColors.moderatePrimary
            : AppColors.goodPrimary;

    final badgeBg = isDry
        ? (context.isDark ? AppColors.darkDryBadge : AppColors.dryBadge)
        : isModerate
            ? (context.isDark ? AppColors.darkModerateBadge : AppColors.moderateBadge)
            : (context.isDark ? AppColors.darkGoodBadge : AppColors.goodBadge);

    final badgeText = isDry
        ? (context.isDark ? AppColors.darkDryBadgeText : AppColors.dryBadgeText)
        : isModerate
            ? (context.isDark ? AppColors.darkModerateBadgeText : AppColors.moderateBadgeText)
            : (context.isDark ? AppColors.darkGoodBadgeText : AppColors.goodBadgeText);

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AnimatedIconButton(
                    icon: Iconsax.arrow_left_2,
                    color: context.textPrimary,
                    onTap: () {
                      ref.read(analysisProvider.notifier).reset();
                      Navigator.of(context).popUntil((r) => r.isFirst);
                    },
                  ),
                  Text(
                    AppStrings.drynessRisk,
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700, fontSize: 17),
                  ),
                  AnimatedIconButton(
                    icon: Iconsax.export_1,
                    color: context.textPrimary,
                    onTap: () async {
                      if (_isSharing) return;
                      _isSharing = true;
                      try {
                        final r = result;
                        await Share.share(
                          'My AC Dryness Check Results:\n\n'
                          'Risk Level: ${r.levelLabel}\n'
                          'Estimated Indoor Humidity: ${r.estimatedIndoorHumidity.toInt()}%\n'
                          'Outdoor Humidity: ${r.outdoorHumidity.toInt()}%\n'
                          'Temperature: ${r.temperature.toInt()}°C\n\n'
                          '${r.environmentLabel} — ${r.description}\n\n'
                          'Check your room\'s dryness with DryMonitor!',
                          subject: 'DryMonitor - AC Dryness Results',
                        );
                      } finally {
                        _isSharing = false;
                      }
                    },
                  ),
                ],
              ),
            ),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(height: 12),

                    // Risk Level — animated
                    Text(
                      result.levelLabel,
                      style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                            fontSize: 44,
                            fontWeight: FontWeight.w800,
                            color: statusColor,
                            shadows: [
                              Shadow(
                                color: statusColor.withValues(alpha: 0.3),
                                blurRadius: 12,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms)
                        .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 600.ms, curve: Curves.elasticOut),

                    const SizedBox(height: 8),

                    // Badge
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 7),
                      decoration: BoxDecoration(
                        color: badgeBg,
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        result.environmentLabel,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: badgeText, fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 200.ms)
                        .slideY(begin: 0.3, end: 0, duration: 400.ms),

                    const SizedBox(height: 20),

                    // Scene
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: SizedBox(
                        height: 200,
                        width: double.infinity,
                        child: isDry || isModerate
                            ? const DesertScene()
                            : const ForestScene(),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 300.ms)
                        .slideY(begin: 0.1, end: 0, duration: 600.ms),

                    const SizedBox(height: 24),

                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24),
                      child: Column(
                        children: [
                          // Description
                          RichText(
                            textAlign: TextAlign.center,
                            text: TextSpan(
                              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    color: context.textPrimary, fontSize: 15),
                              children: [
                                const TextSpan(text: 'Your room currently feels like a\n'),
                                TextSpan(
                                  text: result.environmentComparison,
                                  style: TextStyle(
                                    fontWeight: FontWeight.w800,
                                    color: statusColor,
                                    fontSize: 22,
                                    height: 1.6,
                                  ),
                                ),
                              ],
                            ),
                          )
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 500.ms),

                          const SizedBox(height: 6),

                          Text(
                            result.description,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: context.textSecondary, fontSize: 12),
                            textAlign: TextAlign.center,
                          )
                              .animate()
                              .fadeIn(duration: 400.ms, delay: 600.ms),

                          const SizedBox(height: 28),

                          // Humidity
                          Text(
                            AppStrings.estimatedIndoorHumidity,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: context.textSecondary, fontSize: 12),
                          ),

                          const SizedBox(height: 6),

                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                '${result.estimatedIndoorHumidity.toInt()}%',
                                style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                      fontSize: 38,
                                      fontWeight: FontWeight.w800,
                                      color: statusColor,
                                      shadows: [
                                        Shadow(
                                          color: statusColor.withValues(alpha: 0.2),
                                          blurRadius: 8,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                              ),
                              const SizedBox(width: 14),
                              HumidityIndicator(
                                value: result.estimatedIndoorHumidity / 100,
                                color: statusColor,
                              ),
                            ],
                          )
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 700.ms)
                              .scale(begin: const Offset(0.9, 0.9), end: const Offset(1, 1), duration: 500.ms),

                          Text(
                            result.humidityLabel,
                            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  color: statusColor, fontWeight: FontWeight.w600, fontSize: 12),
                          ),

                          const SizedBox(height: 28),

                          // Symptoms
                          Text(
                            AppStrings.youMayExperience,
                            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w700, fontSize: 15),
                          ),

                          const SizedBox(height: 14),

                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            alignment: WrapAlignment.center,
                            children: result.symptoms.asMap().entries.map((e) {
                              return SymptomChip(
                                label: e.value,
                                color: statusColor,
                                isPositive: result.level == DrynessLevel.good,
                              )
                                  .animate()
                                  .fadeIn(duration: 300.ms, delay: (800 + e.key * 100).ms)
                                  .slideX(begin: 0.1, end: 0, duration: 300.ms);
                            }).toList(),
                          ),

                          const SizedBox(height: 32),

                          // Recommendations Button
                          _HoverButton(
                            onTap: () {
                              Navigator.of(context).push(
                                SlideUpRoute(page: const RecommendationsScreen()),
                              );
                            },
                            child: Container(
                              width: double.infinity,
                              height: 52,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(color: statusColor, width: 1.5),
                              ),
                              child: Center(
                                child: Text(
                                  'View Recommendations',
                                  style: TextStyle(
                                    color: statusColor,
                                    fontWeight: FontWeight.w700,
                                    fontSize: 14,
                                  ),
                                ),
                              ),
                            ),
                          )
                              .animate()
                              .fadeIn(duration: 500.ms, delay: 1000.ms)
                              .slideY(begin: 0.2, end: 0, duration: 500.ms),

                          const SizedBox(height: 32),
                        ],
                      ),
                    ),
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

class _HoverButton extends StatefulWidget {
  final Widget child;
  final VoidCallback onTap;
  const _HoverButton({required this.child, required this.onTap});

  @override
  State<_HoverButton> createState() => _HoverButtonState();
}

class _HoverButtonState extends State<_HoverButton> {
  bool _hovering = false;
  bool _pressing = false;

  @override
  Widget build(BuildContext context) {
    final scale = _pressing ? 0.97 : (_hovering ? 1.03 : 1.0);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.onTap,
        onTapDown: (_) => setState(() => _pressing = true),
        onTapUp: (_) => setState(() => _pressing = false),
        onTapCancel: () => setState(() => _pressing = false),
        child: AnimatedScale(
          scale: scale,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          child: widget.child,
        ),
      ),
    );
  }
}

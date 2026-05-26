import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_ext.dart';
import '../../core/utils/page_transitions.dart';
import '../../core/widgets/animated_icon_button.dart';
import '../../providers/providers.dart';
import '../result/result_screen.dart';
import 'widgets/info_chip.dart';
import 'widgets/progress_ring.dart';

class AnalyzingScreen extends ConsumerStatefulWidget {
  const AnalyzingScreen({super.key});

  @override
  ConsumerState<AnalyzingScreen> createState() => _AnalyzingScreenState();
}

class _AnalyzingScreenState extends ConsumerState<AnalyzingScreen> {
  int _factIndex = 0;
  late Timer _factTimer;
  double _smoothProgress = 0;
  late Timer _progressTimer;
  bool _dataReady = false;

  static const _facts = [
    'ACs can reduce room humidity by 20-40% in just a few hours.',
    'Ideal indoor humidity is between 40-60% for comfort.',
    'Dry air can cause skin irritation, sore throat & poor sleep.',
    'Indoor plants like Peace Lily can naturally increase humidity.',
    'Running AC at 24°C instead of 18°C reduces dryness by ~30%.',
    'A bowl of water near the AC vent adds moisture to the air.',
    'Low humidity makes you feel colder than the actual temperature.',
    'Babies and elderly are more sensitive to dry indoor air.',
  ];

  @override
  void initState() {
    super.initState();
    _factTimer = Timer.periodic(const Duration(seconds: 3), (_) {
      if (mounted) setState(() => _factIndex = (_factIndex + 1) % _facts.length);
    });
    _progressTimer = Timer.periodic(const Duration(milliseconds: 80), (_) {
      if (!mounted) return;
      final providerProgress = ref.read(analysisProvider).progress;
      if (_dataReady) {
        if (_smoothProgress < 1.0) {
          setState(() {
            _smoothProgress += 0.04;
            if (_smoothProgress > 1.0) _smoothProgress = 1.0;
          });
        }
      } else if (providerProgress > 0) {
        // Only crawl after location permission is granted (progress > 0)
        final remaining = 0.95 - _smoothProgress;
        if (remaining > 0.01) {
          setState(() {
            _smoothProgress += remaining * 0.02;
          });
        }
      }
    });
  }

  @override
  void dispose() {
    _factTimer.cancel();
    _progressTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final analysis = ref.watch(analysisProvider);

    ref.listen(analysisProvider, (prev, next) {
      if (next.status == AnalysisStatus.success) {
        setState(() => _dataReady = true);
        final nav = Navigator.of(context);
        Future.delayed(const Duration(seconds: 1), () {
          if (mounted) {
            nav.pushReplacement(
              FadeScaleRoute(page: const ResultScreen()),
            );
          }
        });
      }
      if (next.status == AnalysisStatus.error) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(next.error ?? AppStrings.weatherError),
            backgroundColor: AppColors.dryPrimary,
          ),
        );
        Navigator.of(context).pop();
      }
    });

    final progress = (_smoothProgress * 100).toInt().clamp(0, 100);

    return Scaffold(
      backgroundColor: context.bg,
      body: SafeArea(
        child: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Row(
                children: [
                  AnimatedIconButton(
                    icon: Iconsax.arrow_left_2,
                    color: context.textPrimary,
                    onTap: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
            ),

            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24),
                child: Column(
                  children: [
                    const SizedBox(height: 24),

                    Text(
                      AppStrings.analyzing,
                      style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: context.textPrimary,
                          ),
                    )
                        .animate()
                        .fadeIn(duration: 400.ms)
                        .slideY(begin: -0.2, end: 0, duration: 400.ms),

                    const SizedBox(height: 6),

                    Text(
                      AppStrings.analyzingSubtext,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: context.textSecondary,
                          ),
                      textAlign: TextAlign.center,
                    )
                        .animate()
                        .fadeIn(duration: 400.ms, delay: 100.ms),

                    const SizedBox(height: 48),

                    // Progress Ring
                    ProgressRing(progress: progress)
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 200.ms)
                        .scale(begin: const Offset(0.8, 0.8), end: const Offset(1, 1), duration: 600.ms, curve: Curves.easeOutCubic),

                    const SizedBox(height: 48),

                    // Rotating Facts
                    AnimatedSwitcher(
                      duration: const Duration(milliseconds: 500),
                      child: Container(
                        key: ValueKey(_factIndex),
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          color: context.surface,
                          borderRadius: BorderRadius.circular(16),
                          border: Border.all(color: context.cardBorder),
                          boxShadow: [
                            BoxShadow(
                              color: context.cardShadowColor,
                              blurRadius: 10,
                              offset: const Offset(0, 2),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Icon(
                              Iconsax.lamp_on,
                              color: context.primaryColor,
                              size: 24,
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Did you know?',
                              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                    fontWeight: FontWeight.w700,
                                    color: context.primaryColor,
                                    fontSize: 14,
                                  ),
                            ),
                            const SizedBox(height: 6),
                            Text(
                              _facts[_factIndex],
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: context.textSecondary,
                                    fontSize: 13,
                                    height: 1.5,
                                  ),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),

                    // Weather Info Chips
                    if (analysis.weather != null)
                      Container(
                        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
                        decoration: BoxDecoration(
                          color: context.surface,
                          borderRadius: BorderRadius.circular(16),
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
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InfoChip(
                              icon: Iconsax.drop,
                              label: AppStrings.outsideHumidity,
                              value: '${analysis.weather!.humidity.toInt()}%',
                            )
                                .animate()
                                .fadeIn(duration: 400.ms)
                                .slideY(begin: 0.3, end: 0, duration: 400.ms),
                            Container(width: 1, height: 40, color: context.surfaceVariant),
                            InfoChip(
                              icon: Iconsax.sun_1,
                              label: AppStrings.temperature,
                              value: '${analysis.weather!.temperature.toInt()}°C',
                            )
                                .animate()
                                .fadeIn(duration: 400.ms, delay: 150.ms)
                                .slideY(begin: 0.3, end: 0, duration: 400.ms),
                            Container(width: 1, height: 40, color: context.surfaceVariant),
                            InfoChip(
                              icon: Iconsax.timer_1,
                              label: AppStrings.yourRuntime,
                              value: '${ref.read(roomInputProvider).runtimeHours}h',
                            )
                                .animate()
                                .fadeIn(duration: 400.ms, delay: 300.ms)
                                .slideY(begin: 0.3, end: 0, duration: 400.ms),
                          ],
                        ),
                      )
                          .animate()
                          .fadeIn(duration: 500.ms)
                          .slideY(begin: 0.15, end: 0, duration: 500.ms, curve: Curves.easeOutCubic),

                    const SizedBox(height: 24),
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

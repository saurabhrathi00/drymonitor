import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/theme_ext.dart';
import '../../core/utils/page_transitions.dart';
import '../../core/widgets/animated_icon_button.dart';
import '../../models/room_input.dart';
import '../../providers/providers.dart';
import '../analyzing/analyzing_screen.dart';
import 'widgets/input_card.dart';
import 'widgets/runtime_input_card.dart';
import 'widgets/wind_text.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final input = ref.watch(roomInputProvider);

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
                  const SizedBox(width: 34),
                  const WindText(),
                  AnimatedIconButton(
                    icon: context.isDark ? Iconsax.sun_1 : Iconsax.moon,
                    color: context.textPrimary,
                    onTap: () => _toggleTheme(ref),
                  ),
                ],
              ),
            )
                .animate()
                .fadeIn(duration: 400.ms)
                .slideY(begin: -0.2, end: 0, duration: 400.ms),

            // Scrollable Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 16),

                    // Hero section — headline over AC background
                    ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: Image.asset(
                              context.isDark
                                  ? 'assets/images/ac_unit_night.png'
                                  : 'assets/images/ac_unit_day.png',
                              fit: BoxFit.cover,
                            ),
                          ),
                          Positioned.fill(
                            child: Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.centerLeft,
                                  end: Alignment.centerRight,
                                  colors: [
                                    context.bg.withValues(alpha: context.isDark ? 0.75 : 0.7),
                                    context.bg.withValues(alpha: context.isDark ? 0.3 : 0.2),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 28),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                RichText(
                                  text: TextSpan(
                                    style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                                          fontSize: 28,
                                          height: 1.25,
                                          fontWeight: FontWeight.w800,
                                          color: context.textPrimary,
                                        ),
                                    children: [
                                      const TextSpan(text: 'Is your AC\n'),
                                      TextSpan(
                                        text: 'drying ',
                                        style: TextStyle(color: context.primaryColor),
                                      ),
                                      const TextSpan(text: 'your\nroom too much?'),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 10),
                                Text(
                                  AppStrings.homeSubtext,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                        color: context.textSecondary,
                                        height: 1.4,
                                      ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 600.ms, delay: 100.ms)
                        .slideY(begin: 0.05, end: 0, duration: 600.ms),

                    const SizedBox(height: 20),

                    // Input Cards — staggered
                    ..._buildInputCards(context, ref, input),

                    const SizedBox(height: 24),

                    // CTA Button
                    _HoverScale(
                      child: SizedBox(
                        width: double.infinity,
                        height: 54,
                        child: ElevatedButton(
                          onPressed: () {
                            ref.read(analysisProvider.notifier).analyze();
                            Navigator.of(context).push(
                              SlideUpRoute(page: const AnalyzingScreen()),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: context.isDark
                                ? AppColors.darkPrimary
                                : AppColors.primaryDark,
                            foregroundColor: Colors.white,
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                          child: Text(
                            AppStrings.checkDryness,
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                                  color: context.isDark ? AppColors.darkBackground : Colors.white,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w700,
                                ),
                          ),
                        ),
                      ),
                    )
                        .animate()
                        .fadeIn(duration: 500.ms, delay: 900.ms)
                        .slideY(begin: 0.2, end: 0, duration: 500.ms),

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

  List<Widget> _buildInputCards(BuildContext context, WidgetRef ref, RoomInput input) {
    final cards = <Widget>[
      InputCard(
        icon: Iconsax.element_3,
        label: AppStrings.roomSize,
        value: input.roomSize.label,
        subtitle: input.roomSize.description,
        onTap: () => _showRoomSizePicker(context, ref),
      ),
      InputCard(
        icon: Iconsax.wind,
        label: AppStrings.acType,
        value: input.acType.label,
        onTap: () => _showAcTypePicker(context, ref),
      ),
      InputCard(
        icon: Iconsax.cloud_snow,
        label: AppStrings.acCapacity,
        value: input.acCapacity.label,
        onTap: () => _showAcCapacityPicker(context, ref),
      ),
      RuntimeInputCard(
        hours: input.runtimeHours,
        onChanged: (h) => ref.read(roomInputProvider.notifier).setRuntimeHours(h),
      ),
      InputCard(
        icon: Iconsax.grid_3,
        label: AppStrings.windows,
        value: input.windowStatus.label,
        onTap: () => _showWindowPicker(context, ref),
      ),
    ];

    final widgets = <Widget>[];
    for (var i = 0; i < cards.length; i++) {
      widgets.add(
        _HoverScale(child: cards[i])
            .animate()
            .fadeIn(duration: 400.ms, delay: (400 + i * 80).ms)
            .slideX(begin: 0.08, end: 0, duration: 400.ms),
      );
      if (i < cards.length - 1) widgets.add(const SizedBox(height: 10));
    }
    return widgets;
  }

  void _toggleTheme(WidgetRef ref) {
    final current = ref.read(themeModeProvider);
    ref.read(themeModeProvider.notifier).state = switch (current) {
      ThemeMode.light => ThemeMode.dark,
      ThemeMode.dark => ThemeMode.light,
      ThemeMode.system => ThemeMode.dark,
    };
  }

  void _showRoomSizePicker(BuildContext context, WidgetRef ref) {
    _showOptionSheet(context, title: AppStrings.roomSize,
      options: RoomSize.values.map((e) => e.label).toList(),
      onSelected: (i) => ref.read(roomInputProvider.notifier).setRoomSize(RoomSize.values[i]));
  }

  void _showAcTypePicker(BuildContext context, WidgetRef ref) {
    _showOptionSheet(context, title: AppStrings.acType,
      options: AcType.values.map((e) => e.label).toList(),
      onSelected: (i) => ref.read(roomInputProvider.notifier).setAcType(AcType.values[i]));
  }

  void _showAcCapacityPicker(BuildContext context, WidgetRef ref) {
    _showOptionSheet(context, title: AppStrings.acCapacity,
      options: AcCapacity.values.map((e) => e.label).toList(),
      onSelected: (i) => ref.read(roomInputProvider.notifier).setAcCapacity(AcCapacity.values[i]));
  }

  void _showWindowPicker(BuildContext context, WidgetRef ref) {
    _showOptionSheet(context, title: AppStrings.windows,
      options: WindowStatus.values.map((e) => e.label).toList(),
      onSelected: (i) => ref.read(roomInputProvider.notifier).setWindowStatus(WindowStatus.values[i]));
  }

  void _showOptionSheet(BuildContext context, {
    required String title,
    required List<String> options,
    required ValueChanged<int> onSelected,
  }) {
    showModalBottomSheet(
      context: context,
      backgroundColor: context.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (ctx) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40, height: 4,
              decoration: BoxDecoration(
                color: context.textTertiary.withValues(alpha: 0.3),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            const SizedBox(height: 20),
            Text(title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            ...options.asMap().entries.map(
              (entry) => ListTile(
                title: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.w500)),
                contentPadding: const EdgeInsets.symmetric(horizontal: 28),
                onTap: () { onSelected(entry.key); Navigator.pop(ctx); },
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}

class _HoverScale extends StatefulWidget {
  final Widget child;
  const _HoverScale({required this.child});

  @override
  State<_HoverScale> createState() => _HoverScaleState();
}

class _HoverScaleState extends State<_HoverScale> {
  bool _hovering = false;
  bool _pressing = false;

  @override
  Widget build(BuildContext context) {
    final scale = _pressing ? 0.97 : (_hovering ? 1.02 : 1.0);
    return MouseRegion(
      onEnter: (_) => setState(() => _hovering = true),
      onExit: (_) => setState(() => _hovering = false),
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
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

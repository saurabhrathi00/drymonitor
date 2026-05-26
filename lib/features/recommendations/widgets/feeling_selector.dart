import 'package:flutter/material.dart';

import '../../../core/constants/app_strings.dart';
import '../../../core/theme/theme_ext.dart';

class FeelingSelector extends StatefulWidget {
  const FeelingSelector({super.key});

  @override
  State<FeelingSelector> createState() => _FeelingSelectorState();
}

class _FeelingSelectorState extends State<FeelingSelector> {
  int? _selected;

  static const _feelings = [
    _Feeling('😖', 'Dry Throat'),
    _Feeling('😕', 'Dry Skin'),
    _Feeling('😣', 'Dry Eyes'),
    _Feeling('😴', 'Poor Sleep'),
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            AppStrings.howAreYouFeeling,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.w700,
                ),
          ),
          const SizedBox(height: 4),
          Text(
            AppStrings.feelingSubtext,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: context.textSecondary,
                ),
          ),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: _feelings.asMap().entries.map((entry) {
              final isActive = _selected == entry.key;
              return GestureDetector(
                onTap: () => setState(() => _selected = entry.key),
                child: Column(
                  children: [
                    Container(
                      width: 56,
                      height: 56,
                      decoration: BoxDecoration(
                        color: isActive ? context.iconBg : context.surfaceVariant,
                        borderRadius: BorderRadius.circular(16),
                        border: isActive
                            ? Border.all(color: context.primaryColor, width: 2)
                            : Border.all(color: context.cardBorder),
                        boxShadow: isActive
                            ? [
                                BoxShadow(
                                  color: context.primaryColor.withValues(alpha: 0.15),
                                  blurRadius: 8,
                                  offset: const Offset(0, 2),
                                ),
                              ]
                            : null,
                      ),
                      child: Center(
                        child: Text(
                          entry.value.emoji,
                          style: const TextStyle(fontSize: 26),
                        ),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      entry.value.label,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            fontSize: 11,
                            fontWeight: isActive ? FontWeight.w700 : FontWeight.w500,
                            color: isActive ? context.primaryColor : context.textTertiary,
                          ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }
}

class _Feeling {
  final String emoji;
  final String label;
  const _Feeling(this.emoji, this.label);
}

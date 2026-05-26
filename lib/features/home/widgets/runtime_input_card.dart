import 'package:flutter/material.dart';
import 'package:iconsax_flutter/iconsax_flutter.dart';

import '../../../core/theme/theme_ext.dart';

class RuntimeInputCard extends StatelessWidget {
  final int hours;
  final ValueChanged<int> onChanged;

  const RuntimeInputCard({
    super.key,
    required this.hours,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 13),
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
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              color: context.iconBg,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Iconsax.clock_1,
              color: context.primaryColor,
              size: 20,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Daily AC Runtime',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                        fontSize: 13,
                        color: context.textPrimary,
                      ),
                ),
                const SizedBox(height: 2),
                Text(
                  '$hours Hours / Day',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: context.textSecondary,
                        fontSize: 12,
                      ),
                ),
              ],
            ),
          ),
          _StepperButton(
            icon: Iconsax.minus,
            onTap: hours > 1 ? () => onChanged(hours - 1) : null,
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: Text(
              '$hours',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: context.primaryColor,
                  ),
            ),
          ),
          _StepperButton(
            icon: Iconsax.add,
            onTap: hours < 24 ? () => onChanged(hours + 1) : null,
          ),
        ],
      ),
    );
  }
}

class _StepperButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback? onTap;

  const _StepperButton({required this.icon, this.onTap});

  @override
  Widget build(BuildContext context) {
    final enabled = onTap != null;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 30,
        height: 30,
        decoration: BoxDecoration(
          color: enabled ? context.iconBg : context.surfaceVariant,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Icon(
          icon,
          size: 16,
          color: enabled ? context.primaryColor : context.textTertiary,
        ),
      ),
    );
  }
}

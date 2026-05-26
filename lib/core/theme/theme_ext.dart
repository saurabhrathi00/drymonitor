import 'package:flutter/material.dart';

import 'app_colors.dart';

extension ThemeContext on BuildContext {
  bool get isDark => Theme.of(this).brightness == Brightness.dark;

  Color get bg => isDark ? AppColors.darkBackground : AppColors.background;
  Color get surface => isDark ? AppColors.darkSurface : AppColors.surface;
  Color get surfaceVariant => isDark ? AppColors.darkSurfaceVariant : AppColors.surfaceVariant;
  Color get textPrimary => isDark ? AppColors.darkTextPrimary : AppColors.textPrimary;
  Color get textSecondary => isDark ? AppColors.darkTextSecondary : AppColors.textSecondary;
  Color get textTertiary => isDark ? AppColors.darkTextTertiary : AppColors.textTertiary;
  Color get iconBg => isDark ? AppColors.darkIconBg : AppColors.iconBg;
  Color get primaryColor => isDark ? AppColors.darkPrimary : AppColors.primary;
  Color get cardBorder => isDark ? Colors.white.withValues(alpha: 0.06) : Colors.black.withValues(alpha: 0.04);
  Color get cardShadowColor => isDark ? Colors.black.withValues(alpha: 0.2) : Colors.black.withValues(alpha: 0.04);

  Color dryBadgeBg(bool isDry) => isDark ? AppColors.darkDryBadge : AppColors.dryBadge;
  Color dryBadgeText(bool isDry) => isDark ? AppColors.darkDryBadgeText : AppColors.dryBadgeText;
  Color goodBadgeBg(bool isGood) => isDark ? AppColors.darkGoodBadge : AppColors.goodBadge;
  Color goodBadgeText(bool isGood) => isDark ? AppColors.darkGoodBadgeText : AppColors.goodBadgeText;
  Color moderateBadgeBg() => isDark ? AppColors.darkModerateBadge : AppColors.moderateBadge;
  Color moderateBadgeText() => isDark ? AppColors.darkModerateBadgeText : AppColors.moderateBadgeText;
}

import 'package:flutter/material.dart';

abstract final class AppColors {
  // Primary
  static const primary = Color(0xFF1B5E20);
  static const primaryLight = Color(0xFF2E7D32);
  static const primaryDark = Color(0xFF0D3B13);
  static const accent = Color(0xFF4CAF50);

  // ── Light Mode ──
  static const background = Color(0xFFF8F9FA);
  static const surface = Colors.white;
  static const surfaceVariant = Color(0xFFF1F3F5);
  static const cardShadow = Color(0x0A000000);

  static const textPrimary = Color(0xFF1A1A1A);
  static const textSecondary = Color(0xFF6B7280);
  static const textTertiary = Color(0xFF9CA3AF);

  static const iconBg = Color(0xFFE8F5E9);

  // ── Dark Mode ──
  static const darkBackground = Color(0xFF0F1218);
  static const darkSurface = Color(0xFF1A1F2E);
  static const darkSurfaceVariant = Color(0xFF242B3A);
  static const darkCardShadow = Color(0x20000000);

  static const darkTextPrimary = Color(0xFFF1F3F5);
  static const darkTextSecondary = Color(0xFF9CA3AF);
  static const darkTextTertiary = Color(0xFF6B7280);

  static const darkIconBg = Color(0xFF1A3320);
  static const darkPrimary = Color(0xFF4CAF50);

  // ── Dry State ──
  static const dryPrimary = Color(0xFFE53935);
  static const drySecondary = Color(0xFFFF7043);
  static const dryBadge = Color(0xFFFFEBEE);
  static const dryBadgeText = Color(0xFFD32F2F);
  static const darkDryBadge = Color(0xFF3D1515);
  static const darkDryBadgeText = Color(0xFFEF9A9A);

  // Desert Gradient
  static const desertTop = Color(0xFFFFF3E0);
  static const desertMiddle = Color(0xFFFFCC02);
  static const desertBottom = Color(0xFFE8A000);

  // ── Good State ──
  static const goodPrimary = Color(0xFF2E7D32);
  static const goodSecondary = Color(0xFF66BB6A);
  static const goodBadge = Color(0xFFE8F5E9);
  static const goodBadgeText = Color(0xFF2E7D32);
  static const darkGoodBadge = Color(0xFF1A3320);
  static const darkGoodBadgeText = Color(0xFFA5D6A7);

  // Forest Gradient
  static const forestTop = Color(0xFFE8F5E9);
  static const forestMiddle = Color(0xFF81C784);
  static const forestBottom = Color(0xFF388E3C);

  // ── Moderate State ──
  static const moderatePrimary = Color(0xFFF57C00);
  static const moderateSecondary = Color(0xFFFFB74D);
  static const moderateBadge = Color(0xFFFFF3E0);
  static const moderateBadgeText = Color(0xFFEF6C00);
  static const darkModerateBadge = Color(0xFF3D2A0A);
  static const darkModerateBadgeText = Color(0xFFFFCC80);

  // Progress
  static const progressBackground = Color(0xFFE0E0E0);
  static const progressDry = Color(0xFFE53935);
  static const progressGood = Color(0xFF4CAF50);
  static const progressModerate = Color(0xFFF57C00);
}

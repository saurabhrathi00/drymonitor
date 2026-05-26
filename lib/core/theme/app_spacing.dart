import 'package:flutter/material.dart';

abstract final class AppSpacing {
  static const double xs = 4;
  static const double sm = 8;
  static const double md = 12;
  static const double lg = 16;
  static const double xl = 20;
  static const double xxl = 24;
  static const double xxxl = 32;
  static const double huge = 48;

  static const screenPadding = EdgeInsets.symmetric(horizontal: 20);

  static const cardPadding = EdgeInsets.all(16);

  static const sectionGap = SizedBox(height: 24);
  static const itemGap = SizedBox(height: 12);
  static const smallGap = SizedBox(height: 8);
}

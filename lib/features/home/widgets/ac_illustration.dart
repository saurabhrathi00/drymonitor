import 'package:flutter/material.dart';

import '../../../core/theme/theme_ext.dart';

class AcIllustration extends StatelessWidget {
  const AcIllustration({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Image.asset(
          context.isDark
              ? 'assets/images/ac_unit_night.png'
              : 'assets/images/ac_unit_day.png',
          fit: BoxFit.cover,
          opacity: AlwaysStoppedAnimation(context.isDark ? 0.35 : 0.2),
        ),
      ),
    );
  }
}

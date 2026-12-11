import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppBackground extends StatelessWidget {
  final Widget child;

  const AppBackground({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    final colors = context.roboColors;
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      color: colors.scaffoldBg,
      child: child,
    );
  }
}

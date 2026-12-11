import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class GlassCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? glowColor;
  final double borderRadius;
  final bool isHero;

  const GlassCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.glowColor,
    this.borderRadius = 24,
    this.isHero = false,
  });

  @override
  Widget build(BuildContext context) {
    final colors = context.roboColors;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final bgColor = isHero ? colors.heroCardBg : colors.cardBg;
    final borderColor = isHero
        ? colors.accentPrimary.withValues(alpha: 0.35)
        : (glowColor != null
              ? glowColor!.withValues(alpha: 0.45)
              : colors.cardBorder);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: padding,
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(borderRadius),
        border: Border.all(color: borderColor, width: 1.2),
        gradient: isHero
            ? RadialGradient(
                center: const Alignment(0.0, -0.35),
                radius: 1.15,
                colors: [
                  colors.accentPrimary.withValues(alpha: 0.32),
                  colors.heroCardBg,
                ],
              )
            : null,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: isDark ? 0.28 : 0.05),
            blurRadius: isHero ? 24 : 14,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: child,
    );
  }
}

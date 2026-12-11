import 'package:flutter/material.dart';

@immutable
class RoboThemeColors extends ThemeExtension<RoboThemeColors> {
  final Color scaffoldBg;
  final Color cardBg;
  final Color cardBorder;
  final Color heroCardBg;
  final Color heroTextPrimary;
  final Color heroTextSecondary;
  final Color textPrimary;
  final Color textSecondary;
  final Color navPillBg;
  final Color accentPrimary;
  final Color accentSecondary;
  final Color accentTertiary;
  final Color chipBg;

  const RoboThemeColors({
    required this.scaffoldBg,
    required this.cardBg,
    required this.cardBorder,
    required this.heroCardBg,
    required this.heroTextPrimary,
    required this.heroTextSecondary,
    required this.textPrimary,
    required this.textSecondary,
    required this.navPillBg,
    required this.accentPrimary,
    required this.accentSecondary,
    required this.accentTertiary,
    required this.chipBg,
  });

  // Earthy Forest Hues - Light Mode
  static const light = RoboThemeColors(
    scaffoldBg: Color(0xFFEAE8E1), // Soft Warm Stone
    cardBg: Color(0xFFF5F3ED), // Light Linen Card
    cardBorder: Color(0xFFD6D2C4), // Soft Stone Border
    heroCardBg: Color(0xFF344E41), // Deep Slate Forest Green
    heroTextPrimary: Color(0xFFF5F3ED), // Linen White
    heroTextSecondary: Color(0xFFA3B18A), // Soft Sage
    textPrimary: Color(0xFF2A3A31), // Deep Pine
    textSecondary: Color(0xFF6B7A6F), // Mossy Muted Green
    navPillBg: Color(0xFF344E41), // Deep Slate Forest Green
    accentPrimary: Color(0xFF588157), // Fern Green (Stage 1)
    accentSecondary: Color(0xFF8FA373), // Warm Sage Green (Stage 2)
    accentTertiary: Color(0xFFD97706), // Amber Blossom Gold (Stage 3)
    chipBg: Color(0xFFDDD9CE), // Stone Chip
  );

  // Earthy Forest Hues - Dark Mode
  static const dark = RoboThemeColors(
    scaffoldBg: Color(0xFF161F1B), // Dark Forest Charcoal
    cardBg: Color(0xFF1F2B25), // Deep Pine Card
    cardBorder: Color(0xFF2A3D34), // Pine Border
    heroCardBg: Color(0xFF23322A), // Dense Moss Hero
    heroTextPrimary: Color(0xFFEAE8E1), // Warm Stone Linen
    heroTextSecondary: Color(0xFFA3B18A), // Sage Green
    textPrimary: Color(0xFFEAE8E1), // Soft Stone Text
    textSecondary: Color(0xFF8FA373), // Muted Sage Text
    navPillBg: Color(0xFF1B2621), // Darkest Pine
    accentPrimary: Color(0xFF74A373), // Glowing Fern Green (Stage 1)
    accentSecondary: Color(0xFFB5C49F), // Radiant Sage (Stage 2)
    accentTertiary: Color(0xFFF59E0B), // Golden Amber Blossom (Stage 3)
    chipBg: Color(0xFF25332C), // Pine Chip
  );

  @override
  RoboThemeColors copyWith({
    Color? scaffoldBg,
    Color? cardBg,
    Color? cardBorder,
    Color? heroCardBg,
    Color? heroTextPrimary,
    Color? heroTextSecondary,
    Color? textPrimary,
    Color? textSecondary,
    Color? navPillBg,
    Color? accentPrimary,
    Color? accentSecondary,
    Color? accentTertiary,
    Color? chipBg,
  }) {
    return RoboThemeColors(
      scaffoldBg: scaffoldBg ?? this.scaffoldBg,
      cardBg: cardBg ?? this.cardBg,
      cardBorder: cardBorder ?? this.cardBorder,
      heroCardBg: heroCardBg ?? this.heroCardBg,
      heroTextPrimary: heroTextPrimary ?? this.heroTextPrimary,
      heroTextSecondary: heroTextSecondary ?? this.heroTextSecondary,
      textPrimary: textPrimary ?? this.textPrimary,
      textSecondary: textSecondary ?? this.textSecondary,
      navPillBg: navPillBg ?? this.navPillBg,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      accentSecondary: accentSecondary ?? this.accentSecondary,
      accentTertiary: accentTertiary ?? this.accentTertiary,
      chipBg: chipBg ?? this.chipBg,
    );
  }

  @override
  RoboThemeColors lerp(ThemeExtension<RoboThemeColors>? other, double t) {
    if (other is! RoboThemeColors) return this;
    return RoboThemeColors(
      scaffoldBg: Color.lerp(scaffoldBg, other.scaffoldBg, t)!,
      cardBg: Color.lerp(cardBg, other.cardBg, t)!,
      cardBorder: Color.lerp(cardBorder, other.cardBorder, t)!,
      heroCardBg: Color.lerp(heroCardBg, other.heroCardBg, t)!,
      heroTextPrimary: Color.lerp(heroTextPrimary, other.heroTextPrimary, t)!,
      heroTextSecondary: Color.lerp(
        heroTextSecondary,
        other.heroTextSecondary,
        t,
      )!,
      textPrimary: Color.lerp(textPrimary, other.textPrimary, t)!,
      textSecondary: Color.lerp(textSecondary, other.textSecondary, t)!,
      navPillBg: Color.lerp(navPillBg, other.navPillBg, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      accentSecondary: Color.lerp(accentSecondary, other.accentSecondary, t)!,
      accentTertiary: Color.lerp(accentTertiary, other.accentTertiary, t)!,
      chipBg: Color.lerp(chipBg, other.chipBg, t)!,
    );
  }
}

extension RoboThemeContext on BuildContext {
  RoboThemeColors get roboColors =>
      Theme.of(this).extension<RoboThemeColors>()!;
}

class AppTheme {
  static ThemeData lightTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,
    scaffoldBackgroundColor: RoboThemeColors.light.scaffoldBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: RoboThemeColors.light.accentPrimary,
      brightness: Brightness.light,
      surface: RoboThemeColors.light.cardBg,
    ),
    extensions: const [RoboThemeColors.light],
    chipTheme: ChipThemeData(
      backgroundColor: RoboThemeColors.light.chipBg,
      selectedColor: RoboThemeColors.light.accentPrimary,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600),
      secondaryLabelStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: RoboThemeColors.light.accentPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );

  static ThemeData darkTheme = ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,
    scaffoldBackgroundColor: RoboThemeColors.dark.scaffoldBg,
    colorScheme: ColorScheme.fromSeed(
      seedColor: RoboThemeColors.dark.accentPrimary,
      brightness: Brightness.dark,
      surface: RoboThemeColors.dark.cardBg,
    ),
    extensions: const [RoboThemeColors.dark],
    chipTheme: ChipThemeData(
      backgroundColor: RoboThemeColors.dark.chipBg,
      selectedColor: RoboThemeColors.dark.accentPrimary,
      labelStyle: const TextStyle(fontWeight: FontWeight.w600),
      secondaryLabelStyle: const TextStyle(
        color: Colors.white,
        fontWeight: FontWeight.w600,
      ),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      side: BorderSide.none,
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: RoboThemeColors.dark.accentPrimary,
        foregroundColor: Colors.white,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
    ),
  );
}

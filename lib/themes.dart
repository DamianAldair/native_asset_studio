import 'package:flutter/material.dart';

abstract class AppTheme {
  static const defaultSpace = 16.0;
  static const padding = 10.0;
  static const borderRadiusValue = 6.0;
  static final borderRadius = BorderRadius.circular(borderRadiusValue);
  static const cardRadiusValue = 12.0;
  static const cardRadius = Radius.circular(cardRadiusValue);
  static final cardBorderRadius = BorderRadius.circular(cardRadiusValue);

  static ThemeData themeData(Color color, Brightness brightness) {
    const borderRadiusValue = 6.0;
    final borderRadius = BorderRadius.circular(borderRadiusValue);

    return ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: color,
        brightness: brightness,
      ),
      inputDecorationTheme: InputDecorationTheme(
        border: OutlineInputBorder(borderRadius: borderRadius),
      ),
      sliderTheme: const SliderThemeData(
        // ignore: deprecated_member_use
        year2023: false,
      ),
    );
  }
}

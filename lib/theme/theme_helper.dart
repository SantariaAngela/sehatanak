import 'package:flutter/material.dart';

String _appTheme = "lightCode";
LightCodeColors get appTheme => ThemeHelper().themeColor();
ThemeData get theme => ThemeHelper().themeData();

/// Helper class for managing themes and colors.

// ignore_for_file: must_be_immutable
class ThemeHelper {
  // A map of custom color themes supported by the app
  final Map<String, LightCodeColors> _supportedCustomColor = {
    'lightCode': LightCodeColors()
  };

  // A map of color schemes supported by the app
  final Map<String, ColorScheme> _supportedColorScheme = {
    'lightCode': ColorSchemes.lightCodeColorScheme
  };

  /// Changes the app theme to [_newTheme].
  void changeTheme(String newTheme) {
    _appTheme = newTheme;
  }

  /// Returns the custom color theme for the current theme.
  LightCodeColors _getThemeColors() {
    return _supportedCustomColor[_appTheme] ?? LightCodeColors();
  }

  /// Returns the ThemeData for the current theme.
  ThemeData _getThemeData() {
    var colorScheme =
        _supportedColorScheme[_appTheme] ?? ColorSchemes.lightCodeColorScheme;
    return ThemeData(
      visualDensity: VisualDensity.standard,
      colorScheme: colorScheme,
    );
  }

  /// Public getters
  LightCodeColors themeColor() => _getThemeColors();
  ThemeData themeData() => _getThemeData();
}

class ColorSchemes {
  static final lightCodeColorScheme = ColorScheme.light();
}

/// ---------------------------------------------------------
/// 🎨 Custom Color Definitions
/// ---------------------------------------------------------
class LightCodeColors {
  // 🔹 Core Colors (Gabungan dari kedua versi)
  Color get indigo_900 => const Color(0xFF223A6A);
  Color get indigo_900_cc => const Color(0xCC223A6A);
  Color get indigo_900_01 => const Color(0xFF163570);
  Color get indigo_800 => const Color(0xFF1D438A);
  Color get indigo_800_7f => const Color(0x7F1D438A);

  Color get red_A200_cc => const Color(0xCCFA4F52);
  Color get gray_900_cc => const Color(0xCC221F1F);
  Color get gray_900 => const Color(0xFF221F1F);
  Color get gray_800 => const Color(0xFF464A48);
  Color get gray_50 => const Color(0xFFF8F8F8);

  Color get pink_100 => const Color(0xFFF9B9D3);
  Color get pink_100_01 => const Color(0xFFF8B9D2);
  Color get pink_A400 => const Color(0xFFFF086C);
  Color get pink_A400_01 => const Color(0xFFFF0067);

  Color get white_A700 => const Color(0xFFFFFFFF);
  Color get black_900_21 => const Color(0x21000000);

  Color get teal_900 => const Color(0xFF02542D);
  Color get green_500 => const Color(0xFF3FA173);

  // 🔹 Custom Named Colors
  Color get transparentCustom => Colors.transparent;
  Color get whiteCustom => Colors.white;
  Color get greenCustom => Colors.green;
  Color get redCustom => Colors.red;
  Color get greyCustom => Colors.grey;

  // 🔹 Opacity / Semi-transparent Variants
  Color get color6A223A => const Color(0x6A223A6A);
  Color get color52FA4F => const Color(0x52FA4F52);
  Color get color8A1D43 => const Color(0x8A1D438A);
  Color get color1F221F => const Color(0x1F221F1F);
  Color get color99221F => const Color(0x99221F1F);
  Color get colorCC221F => const Color(0xCC221F1F);
  Color get colorCC221F2 => const Color(0xCC221F1F);
  Color get color7F1D43 => const Color(0x7F1D438A);
  Color get color7F1D432 => const Color(0x7F1D438A);

  // 🔹 Shades
  Color get grey200 => Colors.grey.shade200;
  Color get grey100 => Colors.grey.shade100;
}

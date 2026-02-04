import 'package:flutter/material.dart';

class AppTheme {
  static const Color primaryColor = Color(0xFF9c90e8);
  static const Color primaryColorInner = Color.fromARGB(255, 68, 61, 115);
  static const Color background = Color(0xFF131314);
  static const Color accent1 = Color(0xFF1F2021);
  static const Color borderColor = Color.fromARGB(255, 56, 56, 56);
}

@immutable
class AppPalette extends ThemeExtension<AppPalette> {
  final Color primary;
  final Color background;
  final Color secondary;
  final Color text;
  final Color accent1;
  final Color borderColor;

  final Color sidebarSelectedIconColor;
  final Color sidebarUnselectedIconColor;

  const AppPalette({
    required this.primary,
    required this.background,
    required this.secondary,
    required this.accent1,
    required this.borderColor,
    required this.text,
    required this.sidebarSelectedIconColor,
    required this.sidebarUnselectedIconColor,
  });

  @override
  AppPalette copyWith({
    Color? primary,
    Color? background,
    Color? secondary,
    Color? accent1,
    Color? borderColor,
    Color? text,
    Color? sidebarSelectedIconColor,
    Color? sidebarUnselectedIconColor,
  }) {
    return AppPalette(
      primary: primary ?? this.primary,
      background: background ?? this.background,
      secondary: secondary ?? this.secondary,
      text: text ?? this.text,
      accent1: accent1 ?? this.accent1,
      borderColor: borderColor ?? this.borderColor,
      sidebarSelectedIconColor:
          sidebarSelectedIconColor ?? this.sidebarSelectedIconColor,
      sidebarUnselectedIconColor:
          sidebarUnselectedIconColor ?? this.sidebarUnselectedIconColor,
    );
  }

  @override
  AppPalette lerp(ThemeExtension<AppPalette>? other, double t) {
    if (other is! AppPalette) return this;
    return AppPalette(
      primary: Color.lerp(primary, other.primary, t)!,
      background: Color.lerp(background, other.background, t)!,
      secondary: Color.lerp(secondary, other.secondary, t)!,
      accent1: Color.lerp(accent1, other.accent1, t)!,
      borderColor: Color.lerp(borderColor, other.borderColor, t)!,
      text: Color.lerp(text, other.text, t)!,
      sidebarSelectedIconColor: Color.lerp(
        sidebarSelectedIconColor,
        other.sidebarSelectedIconColor,
        t,
      )!,
      sidebarUnselectedIconColor: Color.lerp(
        sidebarUnselectedIconColor,
        other.sidebarUnselectedIconColor,
        t,
      )!,
    );
  }

  static const dark = AppPalette(
    primary: Color(0xFF6750A4),
    background: Color(0xFF141416),
    // secondary: Color(0xFF1E2021),
    secondary: Color(0xFF242426),
    accent1: Color(0xFF1F2021),
    borderColor: Color.fromARGB(255, 56, 56, 56),
    text: Colors.white,
    sidebarSelectedIconColor: Colors.white,
    sidebarUnselectedIconColor: Colors.black,
  );

  static const light = AppPalette(
    primary: Color(0xFF6750A4),
    secondary: Color(0xfff1f2f7),
    // background: Color(0xffffffff),
    background: Color(0xFF161617),
    accent1: Color(0xFFF5F5F5),
    borderColor: Color(0xFFE0E0E0),
    text: Colors.black,
    sidebarSelectedIconColor: Colors.white,
    sidebarUnselectedIconColor: Colors.black,
  );
}

// Утилита для создания ThemeData
ThemeData createTheme(Brightness brightness) {
  final palette = brightness == Brightness.dark
      ? AppPalette.dark
      : AppPalette.light;

  return ThemeData(
    brightness: brightness,
    extensions: [palette], // Внедряем кастомную палитру
    scaffoldBackgroundColor: palette.background,
    useMaterial3: true,
    fontFamily: 'GoogleSans',
    colorScheme: ColorScheme.fromSeed(
      seedColor: palette.primary,
      brightness: brightness,
      surface: palette.background, // Мапим на стандартные слоты, где возможно
    ),
    // Дополнительная настройка компонентов
    appBarTheme: AppBarTheme(
      backgroundColor: palette.background,
      elevation: 0,
    ),
  );
}

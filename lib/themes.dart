import 'package:flutter/material.dart';

ThemeData appTheme = ThemeData(
  useMaterial3: true,
  scaffoldBackgroundColor: const Color(0xfffff9f1),

  // Application Color scheme
  colorScheme: ColorScheme(
    brightness: Brightness.light,
    primary: Color(0xFFA8573A),
    onPrimary: Color(0xFFFFF8E7),
    secondary: Color(0xfffdca9f),
    onSecondary: Color(0xff3e1206),
    error: Color(0xFFD32F2F),
    onError: Color(0xFFFFEBEE),
    surface: Color(0xfffff9f1),
    onSurface: Color(0xff3c2a1c),
  ),

  // 📝 Typography: Setting up cozy, readable defaults
  textTheme: const TextTheme(
    displayLarge: TextStyle(
      fontSize: 42,
      fontWeight: FontWeight.bold,
      color: Color(0xff3c2a1c),
    ),
    titleLarge: TextStyle(
      fontSize: 32,
      fontWeight: FontWeight.w700,
      color: Color(0xff3c2a1c),
    ),
    bodyLarge: TextStyle(fontSize: 24, color: Color(0xff3c2a1c)),
    bodyMedium: TextStyle(fontSize: 18, color: Color(0xff3c2a1c)),
  ),

  // 🔘 Button Theme: For your "Pre-order" and "Vote" buttons
  elevatedButtonTheme: ElevatedButtonThemeData(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFFA8573A),
      foregroundColor: const Color(0xFFFFF8E7),
      elevation: 2,
      textStyle: TextStyle(
        fontSize: 18.0,
        fontWeight: FontWeight.w600,
      ),
      // Flat design fits the retro aesthetic better
      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
      shape: StadiumBorder(),
    ),
  ),

  // 🖼️ Card Theme: For the "Daily Crumbs" feed items
  cardTheme: CardThemeData(
    color: const Color(0xFFFFF8E7),
    elevation: 2,
    shadowColor: const Color(0xff3e1206).withValues(alpha: 0.08),
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
  ),
);

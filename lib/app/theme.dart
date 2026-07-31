import 'package:flutter/material.dart';
final darkTheme = ThemeData(
  brightness: Brightness.dark,
  scaffoldBackgroundColor: Color(0xFF0A0A0F),
  primaryColor: Color(0xFFFF6B35),
  colorScheme: ColorScheme.dark(
    primary: Color(0xFFFF6B35),
    secondary: Color(0xFF00D4AA),
    surface: Color(0xFF141420),
  ),
  appBarTheme: AppBarTheme(backgroundColor: Color(0xFF0A0A0F), elevation: 0, centerTitle: true),
  bottomNavigationBarTheme: BottomNavigationBarThemeData(
    backgroundColor: Color(0xFF141420),
    selectedItemColor: Color(0xFFFF6B35),
    unselectedItemColor: Color(0xFF666680),
    type: BottomNavigationBarType.fixed,
  ),
);

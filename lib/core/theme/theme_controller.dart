import 'package:flutter/material.dart';

/// Global, app-wide dark mode switch. Any screen can read
/// [ThemeController.isDarkMode] or flip it — the whole app listens
/// via [ThemeController.themeMode] in app.dart.
class ThemeController {
  static final ValueNotifier<ThemeMode> themeMode =
      ValueNotifier<ThemeMode>(ThemeMode.light);

  static bool get isDarkMode => themeMode.value == ThemeMode.dark;

  static void setDarkMode(bool value) {
    themeMode.value = value ? ThemeMode.dark : ThemeMode.light;
  }

  static void toggle() {
    setDarkMode(!isDarkMode);
  }
}
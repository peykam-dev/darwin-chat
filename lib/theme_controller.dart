import 'package:flutter/cupertino.dart';

/// A simple controller to manage the theme brightness of the application.
/// It uses [ValueNotifier] to notify listeners when the theme changes.
class ThemeController {
  // Private constructor
  ThemeController._internal();

  // Singleton instance
  static final ThemeController _instance = ThemeController._internal();

  // Getter for the singleton instance
  static ThemeController get instance => _instance;

  /// The current brightness of the app (Light or Dark).
  final ValueNotifier<Brightness> brightness = ValueNotifier<Brightness>(Brightness.light);

  /// Toggles between Light and Dark mode.
  void toggleTheme() {
    brightness.value = brightness.value == Brightness.light 
        ? Brightness.dark 
        : Brightness.light;
  }

  /// Sets the theme to a specific brightness.
  void setTheme(Brightness newBrightness) {
    brightness.value = newBrightness;
  }
}

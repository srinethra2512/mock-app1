import 'package:flutter/material.dart';

class SettingsStore extends ChangeNotifier {
  SettingsStore._();
  static final SettingsStore instance = SettingsStore._();

  ThemeMode _themeMode = ThemeMode.system;
  double _textScale = 1.0;

  ThemeMode get themeMode => _themeMode;
  double get textScale => _textScale;

  void setThemeMode(ThemeMode mode) {
    _themeMode = mode;
    notifyListeners();
  }

  void setTextScale(double value) {
    _textScale = value.clamp(0.9, 1.3);
    notifyListeners();
  }
}

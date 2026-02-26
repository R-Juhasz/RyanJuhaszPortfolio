import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final themeControllerProvider =
NotifierProvider<ThemeController, ThemeMode>(ThemeController.new);

class ThemeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() => ThemeMode.system;

  void setMode(ThemeMode mode) => state = mode;

  void toggleLightDark() {
    if (state == ThemeMode.system) {
      state = ThemeMode.dark;
      return;
    }
    state = (state == ThemeMode.dark) ? ThemeMode.light : ThemeMode.dark;
  }
}
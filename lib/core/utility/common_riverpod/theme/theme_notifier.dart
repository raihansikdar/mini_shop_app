import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/core/local_storage/local_storage.dart';

class ThemeNotifier extends StateNotifier<ThemeMode> {

  ThemeNotifier() : super(LocalStorage.themeMode ?? ThemeMode.light) {
    _loadThemeMode();
  }

  void changeTheme() async {
    if (state == ThemeMode.light) {
      state = ThemeMode.dark;
    } else {
      state = ThemeMode.light;
    }

    await LocalStorage.setThemeMode(themeMode: state);
  }

  void _loadThemeMode() async {
    await LocalStorage.getThemeMode();
    state = LocalStorage.themeMode ?? ThemeMode.light;
  }
}
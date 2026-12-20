import 'package:flutter/material.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/local_storage/storage_constant.dart';

import 'package:shared_preferences/shared_preferences.dart';

class LocalStorage {
  static ThemeMode? _themeMode;
  static ThemeMode? get themeMode => _themeMode;


  // >----------------->> Theme <<------------------<

  static Future<void> setThemeMode({required ThemeMode themeMode}) async {
    final sharedPreferences = await SharedPreferences.getInstance();

    await sharedPreferences.setString(
      StorageConstant.themeMode,
      themeMode == ThemeMode.light ? 'light' : 'dark',
    );

    _themeMode = themeMode;
    AppLogs.kLog("====> Set themeMode: $_themeMode");
  }

  static Future<void> getThemeMode() async {
    final sharedPreferences = await SharedPreferences.getInstance();

    final saveThemeMode =
        sharedPreferences.getString(StorageConstant.themeMode) ?? 'light';
    _themeMode = saveThemeMode == 'light' ? ThemeMode.light : ThemeMode.dark;

    AppLogs.kLog("====> Get themeMode: $_themeMode");
  }
}

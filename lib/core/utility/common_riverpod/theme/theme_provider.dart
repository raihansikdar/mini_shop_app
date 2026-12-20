import 'package:flutter/material.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/core/utility/common_riverpod/theme/theme_notifier.dart';

final themeProvider = StateNotifierProvider<ThemeNotifier,ThemeMode>((ref){
  return ThemeNotifier();
});
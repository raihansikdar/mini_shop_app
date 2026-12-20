import 'package:flutter/material.dart';
import 'package:mini_shop_app/core/utility/style/theme/app_theme_color.dart';

extension AppThemeContextExtension on BuildContext {
  AppThemeColors get colors => Theme.of(this).extension<AppThemeColors>()!;
}

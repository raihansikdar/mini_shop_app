import 'package:flutter/material.dart';
import 'package:mini_shop_app/core/utility/style/colors/app_colors.dart';
import 'package:mini_shop_app/core/utility/style/theme/app_theme_color.dart';

class AppTheme {
  AppTheme._();

  static ThemeData lightTheme = ThemeData(
    brightness: Brightness.light,
    scaffoldBackgroundColor: AppColors.lightBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.lightAppbarColor,
      surfaceTintColor: Colors.transparent,
    ),
    extensions: const [
      AppThemeColors(
        primaryColor: AppColors.primary,
        backgroundColor: AppColors.lightBackground,
        emptyStateSurfaceColor: AppColors.lightEmptyStateSurfaceColor,
        textPrimaryColor: AppColors.lightTextPrimaryColor,
        textSecondaryColor: AppColors.lightTextSecondaryColor,
        cardColor: AppColors.lightCardColor,
        cardBorderColor: AppColors.lightCardBorderColor,
        buttonBackgroundColor: AppColors.lightButtonBackgroundColor,
        buttonBorderColor: AppColors.lightButtonBorderColor,
        dividerCardColor: AppColors.lightDividerCardColor,
        disableButtonColor: AppColors.lightDisableButtonColor,
        tabActiveColor: AppColors.lightTabActiveColor,
        tabBackGroundColor: AppColors.lightTabBackgroundColor,
        appbarColor: AppColors.lightAppbarColor,
        shadowColor: AppColors.lightShadowColor,
        inverseColor: AppColors.lightInverseColor,
      ),
    ],
  );

  static ThemeData darkTheme = ThemeData(
    brightness: Brightness.dark,
    scaffoldBackgroundColor: AppColors.darkBackground,
    appBarTheme: const AppBarTheme(
      backgroundColor: AppColors.darkCardColor,
      surfaceTintColor: Colors.transparent,
    ),

    extensions: const [
      AppThemeColors(
        primaryColor: AppColors.primary,
        backgroundColor: AppColors.darkBackground,
        emptyStateSurfaceColor: AppColors.darkEmptyStateSurfaceColor,
        textPrimaryColor: AppColors.darkTextPrimary,
        textSecondaryColor: AppColors.darkTextSecondary,
        cardColor: AppColors.darkCardColor,
        cardBorderColor: AppColors.darkCardBorderColor,
        buttonBackgroundColor: AppColors.darkButtonBackgroundColor,
        buttonBorderColor: AppColors.darkButtonBorderColor,
        dividerCardColor: AppColors.darkDividerCardColor,
        disableButtonColor: AppColors.darkDisableButtonColor,
        tabActiveColor: AppColors.darkTabActiveColor,
        tabBackGroundColor: AppColors.darkTabBackgroundColor,
        appbarColor: AppColors.darkAppbarColor,
        shadowColor: AppColors.darkShadowColor,
        inverseColor: AppColors.darkInverseColor,
      ),
    ],
  );
}

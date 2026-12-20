import 'package:flutter/material.dart';

@immutable
class AppThemeColors extends ThemeExtension<AppThemeColors> {
  final Color primaryColor;
  final Color backgroundColor;
  final Color emptyStateSurfaceColor;
  final Color textPrimaryColor;
  final Color textSecondaryColor;
  final Color cardColor;
  final Color cardBorderColor;
  final Color buttonBackgroundColor;
  final Color buttonBorderColor;
  final Color dividerCardColor;
  final Color disableButtonColor;
  final Color tabActiveColor;
  final Color tabBackGroundColor;
  final Color appbarColor;
  final Color shadowColor;
  final Color inverseColor;

  const AppThemeColors({
    required this.primaryColor,
    required this.backgroundColor,
    required this.emptyStateSurfaceColor,
    required this.textPrimaryColor,
    required this.textSecondaryColor,
    required this.cardColor,
    required this.cardBorderColor,
    required this.buttonBackgroundColor,
    required this.buttonBorderColor,
    required this.dividerCardColor,
    required this.disableButtonColor,
    required this.tabActiveColor,
    required this.tabBackGroundColor,
    required this.appbarColor,
    required this.shadowColor,
    required this.inverseColor,
  });

  @override
  AppThemeColors copyWith({
    Color? primaryColor,
    Color? backgroundColor,
    Color? emptyStateSurfaceColor,
    Color? textPrimaryColor,
    Color? textSecondaryColor,
    Color? cardColor,
    Color? cardBorderColor,
    Color? buttonBackgroundColor,
    Color? buttonBorderColor,
    Color? dividerCardColor,
    Color? disableButtonColor,
    Color? tabActiveColor,
    Color? tabBackGroundColor,
    Color? appbarColor,
    Color? shadowColor,
    Color? inverseColor,
  }) {
    return AppThemeColors(
      primaryColor: primaryColor ?? this.primaryColor,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      emptyStateSurfaceColor:
          emptyStateSurfaceColor ?? this.emptyStateSurfaceColor,
      textPrimaryColor: textPrimaryColor ?? this.textPrimaryColor,
      textSecondaryColor: textSecondaryColor ?? this.textSecondaryColor,
      cardColor: cardColor ?? this.cardColor,
      cardBorderColor: cardBorderColor ?? this.cardBorderColor,
      buttonBackgroundColor:
          buttonBackgroundColor ?? this.buttonBackgroundColor,
      buttonBorderColor: buttonBorderColor ?? this.buttonBorderColor,
      dividerCardColor: dividerCardColor ?? this.dividerCardColor,
      disableButtonColor: disableButtonColor ?? this.disableButtonColor,
      tabActiveColor: tabActiveColor ?? this.tabActiveColor,
      tabBackGroundColor: tabBackGroundColor ?? this.tabBackGroundColor,
      appbarColor: appbarColor ?? this.appbarColor,
      shadowColor: shadowColor ?? this.shadowColor,
      inverseColor: inverseColor ?? this.inverseColor,
    );
  }

  @override
  AppThemeColors lerp(AppThemeColors? other, double t) {
    if (other == null) return this;
    return AppThemeColors(
      primaryColor: Color.lerp(primaryColor, other.primaryColor, t)!,
      backgroundColor: Color.lerp(backgroundColor, other.backgroundColor, t)!,
      emptyStateSurfaceColor: Color.lerp(
        emptyStateSurfaceColor,
        other.emptyStateSurfaceColor,
        t,
      )!,
      textPrimaryColor: Color.lerp(
        textPrimaryColor,
        other.textPrimaryColor,
        t,
      )!,
      textSecondaryColor: Color.lerp(
        textSecondaryColor,
        other.textSecondaryColor,
        t,
      )!,
      cardColor: Color.lerp(cardColor, other.cardColor, t)!,
      cardBorderColor: Color.lerp(cardBorderColor, other.cardBorderColor, t)!,
      buttonBackgroundColor: Color.lerp(
        buttonBackgroundColor,
        other.buttonBackgroundColor,
        t,
      )!,
      buttonBorderColor: Color.lerp(
        buttonBorderColor,
        other.buttonBorderColor,
        t,
      )!,
      dividerCardColor: Color.lerp(
        dividerCardColor,
        other.dividerCardColor,
        t,
      )!,
      disableButtonColor: Color.lerp(
        disableButtonColor,
        other.disableButtonColor,
        t,
      )!,
      tabActiveColor: Color.lerp(tabActiveColor, other.tabActiveColor, t)!,
      tabBackGroundColor: Color.lerp(
        tabBackGroundColor,
        other.tabBackGroundColor,
        t,
      )!,
      appbarColor: Color.lerp(appbarColor, other.appbarColor, t)!,
      shadowColor: Color.lerp(shadowColor, other.shadowColor, t)!,
      inverseColor: Color.lerp(inverseColor, other.inverseColor, t)!,
    );
  }
}

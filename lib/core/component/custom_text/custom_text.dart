import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:text_component/text_component.dart';

class CustomText extends StatelessWidget {
  const CustomText({
    super.key,
    required this.text,
    this.maxLines,
    this.textAlign,
    this.overflow,
    this.strutStyle,
    this.textDirection,
    this.softWrap,
    this.locale,
    this.textScalar,
    this.semanticsLabel,
    this.textWidthBasis,
    this.textHeightBehavior,
    this.selectionColor,
    this.color,
    this.backgroundColor,
    this.fontSize,
    this.fontWeight,
    this.fontStyle,
    this.letterSpacing,
    this.wordSpacing,
    this.textBaseline,
    this.height,
    this.leadingDistribution,
    this.foreground,
    this.background,
    this.shadows,
    this.fontFeatures,
    this.fontVariations,
    this.decoration,
    this.decorationColor,
    this.decorationStyle,
    this.decorationThickness,
    this.debugLabel,
    this.fontFamily,
    this.fontFamilyFallback,
    this.package,
    this.maxLength,
    this.showEllipsis = true,
    this.optimisedText = false,
    this.width,
  });

  // Required
  final String text;

  // TextComponent API
  final int? maxLines;
  final TextAlign? textAlign;
  final TextOverflow? overflow;
  final StrutStyle? strutStyle;
  final TextDirection? textDirection;
  final bool? softWrap;
  final Locale? locale;
  final TextScaler? textScalar;
  final String? semanticsLabel;
  final TextWidthBasis? textWidthBasis;
  final TextHeightBehavior? textHeightBehavior;
  final Color? selectionColor;

  // Color
  final Color? color;
  final Color? backgroundColor;

  // Font
  final double? fontSize;
  final FontWeight? fontWeight;
  final FontStyle? fontStyle;
  final double? letterSpacing;
  final double? wordSpacing;
  final TextBaseline? textBaseline;
  final double? height;
  final TextLeadingDistribution? leadingDistribution;

  // Paint
  final Paint? foreground;
  final Paint? background;

  // Styling
  final List<Shadow>? shadows;
  final List<FontFeature>? fontFeatures;
  final List<FontVariation>? fontVariations;
  final TextDecoration? decoration;
  final Color? decorationColor;
  final TextDecorationStyle? decorationStyle;
  final double? decorationThickness;

  // Font family
  final String? debugLabel;
  final String? fontFamily;
  final List<String>? fontFamilyFallback;
  final String? package;

  // TextComponent specific
  final int? maxLength;
  final bool showEllipsis;
  final bool optimisedText;
  final double? width;

  @override
  Widget build(BuildContext context) {
    // Premium Compact Typography: 10% balanced slim down across full app
    final effectiveFontSize = fontSize != null ? (fontSize! * 0.90) : 13.5.sp;
    final effectiveLocale = locale ?? Localizations.localeOf(context);
    final effectiveFontFamily = fontFamily ?? 'Inter';
        // (effectiveLocale.languageCode == 'bn'
        //     ? 'NotSerifBengali'
        //     : 'Inter');

    return TextComponent(
      text: text,

      maxLines: maxLines,
      textAlign: textAlign,
      overflow: overflow,
      strutStyle: strutStyle,
      textDirection: textDirection,
      softWrap: softWrap,
      locale: locale,
      textScalar: textScalar,
      semanticsLabel: semanticsLabel,
      textWidthBasis: textWidthBasis,
      textHeightBehavior: textHeightBehavior,
      selectionColor: selectionColor,

      color: color ?? context.colors.textPrimaryColor,
      backgroundColor: backgroundColor,

      fontSize: effectiveFontSize,
      fontWeight: fontWeight ?? FontWeight.w500,
      fontStyle: fontStyle,
      letterSpacing: letterSpacing,
      wordSpacing: wordSpacing,
      textBaseline: textBaseline,
      height: height,
      leadingDistribution: leadingDistribution,

      foreground: foreground,
      background: background,

      shadows: shadows,
      fontFeatures: fontFeatures,
      fontVariations: fontVariations,
      decoration: decoration,
      decorationColor: decorationColor,
      decorationStyle: decorationStyle,
      decorationThickness: decorationThickness,

      debugLabel: debugLabel,
      fontFamily: effectiveFontFamily,
      fontFamilyFallback: fontFamilyFallback,
      package: package,

      maxLength: maxLength,
      showEllipsis: showEllipsis,
      optimisedText: optimisedText,
      width: width,
    );
  }
}

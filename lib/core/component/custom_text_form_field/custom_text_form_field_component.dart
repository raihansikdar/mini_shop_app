import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';

class CustomTextFormFieldComponent extends StatelessWidget {
  final String? titleText;
  final Color? titleTextColor;
  final double? titleTextFontSize;
  final FontWeight? titleTextFontWight;

  final TextEditingController? controller;
  final String? hintText;
  final String? labelText;

  final Widget? prefixIcon;
  final Widget? suffixIcon;

  final TextInputType? keyboardType;
  final bool obscureText;
  final bool readOnly;

  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final void Function(String)? onFieldSubmitted;
  final void Function()? onTap;

  final int maxLines;
  final bool enabled;

  final FocusNode? focusNode;

  // Customization
  final Color? fillColor;
  final bool filled;

  final Color? enabledBorderColor;
  final Color? focusedBorderColor;
  final Color? errorBorderColor;

  final double borderRadius;
  final double borderWidth;

  final EdgeInsetsGeometry? contentPadding;

  final TextStyle? hintStyle;
  final TextStyle? labelStyle;
  final TextStyle? textStyle;
  final TextInputAction? textInputAction;

  final TextAlign textAlign;

  const CustomTextFormFieldComponent({
    super.key,
    this.titleText,
    this.titleTextColor,
    this.titleTextFontSize,
    this.titleTextFontWight,

    this.controller,
    this.hintText,
    this.labelText,
    this.prefixIcon,
    this.suffixIcon,
    this.keyboardType,
    this.obscureText = false,
    this.readOnly = false,
    this.validator,
    this.onChanged,
    this.onFieldSubmitted,
    this.onTap,
    this.maxLines = 1,
    this.enabled = true,
    this.focusNode,
    this.textInputAction,

    // customization
    this.fillColor,
    this.filled = true,
    this.enabledBorderColor,
    this.focusedBorderColor,
    this.errorBorderColor,
    this.borderRadius = 8,
    this.borderWidth = 1.2,
    this.contentPadding,
    this.hintStyle,
    this.labelStyle,
    this.textStyle,

    this.textAlign = TextAlign.start,

  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (titleText != null && titleText!.trim().isNotEmpty) ...[
          CustomText(
            text: titleText!,
            fontSize: titleTextFontSize ?? 11.5.sp,
            fontWeight: titleTextFontWight ?? FontWeight.w500,
            color: titleTextColor ?? context.colors.textPrimaryColor,
          ),
          Gap(4.h),
        ],
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: obscureText,
          readOnly: readOnly,
          validator: validator,
          onChanged: onChanged,
          onFieldSubmitted: onFieldSubmitted,
          onTap: onTap,
          maxLines: maxLines,
          enabled: enabled,
          focusNode: focusNode,
          textInputAction: textInputAction,
          textAlign: textAlign,
          style: textStyle ?? TextStyle(fontSize: 12.5.sp, color: context.colors.textPrimaryColor),
          decoration: InputDecoration(
            hintText: hintText,
            labelText: labelText,

            hintStyle: hintStyle ?? TextStyle(color: context.colors.textSecondaryColor, fontSize: 11.5.sp, fontWeight: FontWeight.w400),
            labelStyle: labelStyle,

            prefixIcon: prefixIcon,
            prefixIconColor: context.colors.textSecondaryColor,
            suffixIcon: suffixIcon,
            suffixIconColor: context.colors.textSecondaryColor,

            filled: filled,
            fillColor: fillColor ?? context.colors.backgroundColor,

            contentPadding:
            contentPadding ??
                EdgeInsets.symmetric(
                  horizontal: 13.w,
                  vertical: 9.h,
                ),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: enabledBorderColor ?? context.colors.cardBorderColor,
                width: borderWidth,
              ),
            ),

            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: enabledBorderColor ?? context.colors.cardBorderColor,
                width: borderWidth,
              ),
            ),

            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: focusedBorderColor ?? context.colors.textSecondaryColor,
                width: borderWidth,
              ),
            ),

            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: errorBorderColor ?? Colors.red,
                width: borderWidth,
              ),
            ),

            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(borderRadius),
              borderSide: BorderSide(
                color: errorBorderColor ?? Colors.red,
                width: borderWidth,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

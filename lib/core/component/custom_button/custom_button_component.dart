import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/utility/style/colors/app_colors.dart';

class CustomButtonComponent extends StatelessWidget {
  const CustomButtonComponent({
    super.key,
    required this.text,
    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.prefixIcon,
    this.suffixIcon,
    this.fontSize,
    this.textColor,
    this.fontWeight,
    this.padding,
    this.height,
    this.width,
    this.borderRadius,
  });

  final String text;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double? fontSize;
  final Color? textColor;
  final FontWeight? fontWeight;
  final double? padding;
  final double? height;
  final double? width;
  final double? borderRadius;

  @override
  Widget build(BuildContext context) {
    // Proportional slim height (default 36.h instead of chunky 40.h)
    final effectiveHeight = height != null ? (height! * 0.90) : 36.h;

    return SizedBox(
      height: effectiveHeight,
      width: width,
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.symmetric(horizontal: 8.w),
          backgroundColor:
              backgroundColor ?? context.colors.buttonBackgroundColor,
          disabledBackgroundColor: context.colors.disableButtonColor,
          elevation: 8,
          shadowColor: const Color(0x33000000),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius ?? 8.r),
            side: BorderSide(color: borderColor ?? Colors.transparent),
          ),
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: padding ?? 8.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (prefixIcon != null) ...[prefixIcon!, SizedBox(width: 8.w)],

              Flexible(
                child: CustomText(
                  text: text,
                  color: textColor ?? AppColors.whiteColor,
                  fontSize: fontSize ?? 14.sp,
                  fontWeight: fontWeight ?? FontWeight.w500,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              ),

              if (suffixIcon != null) ...[SizedBox(width: 8.w), suffixIcon!],
            ],
          ),
        ),
      ),
    );
  }
}

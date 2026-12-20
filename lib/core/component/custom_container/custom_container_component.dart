import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomContainerComponent extends StatelessWidget {
  const CustomContainerComponent({
    super.key,
    this.height,
    this.width,
    this.borderRadius,
    this.backgroundColor,
    this.border,
    this.gradient,
    this.transform,
    this.boxShadow,
    this.padding,
    this.alignment,
    this.onTap,
    this.constraints,
    this.child,
  });

  final double? height;
  final double? width;
  final BorderRadius? borderRadius;
  final Color? backgroundColor;
  final BoxBorder? border;
  final Gradient? gradient;
  final Matrix4? transform;
  final EdgeInsetsGeometry? padding;
  final List<BoxShadow>? boxShadow;
  final VoidCallback? onTap;
  final AlignmentGeometry? alignment;
  final BoxConstraints? constraints;
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height,
        width: width,
        padding: padding,
        transform: transform ?? Matrix4.translationValues(0, 0, 0),
        alignment: alignment,
        constraints: constraints,
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          borderRadius: borderRadius ?? BorderRadius.circular(8.w),
          border: border,
          gradient: gradient,
          // boxShadow: boxShadow ?? [
          //   BoxShadow(
          //     color: Color(0xFFFFADD0),
          //     blurRadius: 4,
          //     offset: Offset(0, 4),
          //     spreadRadius: -4,
          //   ),
          //   BoxShadow(
          //     color: Color(0xFFFFD6E7),
          //     blurRadius: 32,
          //     offset: Offset(0, 16),
          //     spreadRadius: -4,
          //   )
          // ]

          boxShadow: boxShadow /*?? [
            BoxShadow(
              color: Color(0x33000000),
              blurRadius: 2,
              offset: Offset(0, 1),
              spreadRadius: 0,
            )
          ],*/,
        ),
        child: child,
      ),
    );
  }
}

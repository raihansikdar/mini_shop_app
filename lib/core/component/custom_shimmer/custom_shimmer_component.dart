import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/utility/style/colors/app_colors.dart';
import 'package:mini_shop_app/gen/assets.gen.dart';
import 'package:shimmer/shimmer.dart';

class CustomShimmerComponent extends StatelessWidget {
  const CustomShimmerComponent({super.key, required this.height, required this.width, this.borderRadius});

  final double height;
  final double width;
  final BorderRadiusGeometry?  borderRadius;

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
        baseColor: Colors.grey.withValues(alpha: 0.6),
        highlightColor:
        Colors.black.withValues(alpha: 0.04),
        period: const Duration(milliseconds: 800),
        direction: ShimmerDirection.ltr,
        child: Container(
          height: height,
          width: width,
          decoration: BoxDecoration(
            color: AppColors.primary.withValues(alpha: 0.2),
            borderRadius: borderRadius ?? BorderRadius.circular( 12.r),
          ),
        )
    );
  }
}


class PhotoShimmer extends StatelessWidget {
  const PhotoShimmer({super.key, required this.height, required this.width, this.borderRadius});

  final double height;
  final double width;
  final BorderRadiusGeometry?  borderRadius;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Center(
          child: Opacity(
            opacity: 0.07,
            child: Image.asset(
              Assets.images.logo.path,
              // width: 100 ,

              fit: BoxFit.contain,
            ),
          ),
        ),
        Shimmer.fromColors(
            baseColor: Colors.grey.withValues(alpha: 0.6),
            highlightColor:
            Colors.black.withValues(alpha: 0.04),
            period: const Duration(milliseconds: 800),
            direction: ShimmerDirection.ltr,
            child: Container(
              height: height,
              width: width,
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.2),
                borderRadius: borderRadius ?? BorderRadius.circular( 12.r),
              ),
            )
        ),
      ],
    );
  }
}
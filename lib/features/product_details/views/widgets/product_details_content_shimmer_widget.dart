import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mini_shop_app/core/component/custom_shimmer/custom_shimmer_component.dart';

class ProductDetailsContentShimmerWidget extends StatelessWidget {
  const ProductDetailsContentShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final contentWidth = MediaQuery.sizeOf(context).width - 36.w;

    return Padding(
      padding: EdgeInsets.fromLTRB(18.w, 18.h, 18.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomShimmerComponent(height: 18.h, width: 100.w),
              CustomShimmerComponent(height: 18.h, width: 54.w),
            ],
          ),
          Gap(14.h),
          CustomShimmerComponent(height: 18.h, width: contentWidth * 0.78),
          Gap(12.h),
          CustomShimmerComponent(height: 10.h, width: 82.w),
          Gap(16.h),
          Row(
            children: [
              CustomShimmerComponent(height: 22.h, width: 100.w),
              Gap(10.w),
              CustomShimmerComponent(height: 12.h, width: 68.w),
            ],
          ),
          Gap(22.h),
          CustomShimmerComponent(height: 14.h, width: 110.w),
          Gap(10.h),
          CustomShimmerComponent(height: 10.h, width: contentWidth),
          Gap(8.h),
          CustomShimmerComponent(height: 10.h, width: contentWidth * 0.92),
          Gap(8.h),
          CustomShimmerComponent(height: 10.h, width: contentWidth * 0.68),
        ],
      ),
    );
  }
}

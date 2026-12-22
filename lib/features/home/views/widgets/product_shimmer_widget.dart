import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_shimmer/custom_shimmer_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';

class ProductShimmerWidget extends StatelessWidget {
  const ProductShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.all(16.w),
          itemCount: 6,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 14.w,
            mainAxisSpacing: 14.h,
            childAspectRatio: 0.68,
          ),
          itemBuilder: (context, index) {
            return CustomContainerComponent(
              backgroundColor: context.colors.cardColor,
              borderRadius: BorderRadius.circular(12.r),
              border: Border.all(color: context.colors.cardBorderColor.withValues(alpha: 0.6)),
              // boxShadow: [
              //   BoxShadow(
              //     color: Colors.black.withValues(alpha: 0.04),
              //     blurRadius: 12.r,
              //     offset: Offset(0, 2.h),
              //   ),
              // ],
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  PhotoShimmer(height: 150.h, width: double.infinity,),
                  Padding(
                    padding: EdgeInsets.fromLTRB(6.w, 6.h, 12.w, 6.h),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomShimmerComponent(height: 10.h, width: double.infinity,),

                        SizedBox(height: 4.h),
                        CustomShimmerComponent(height: 10.h, width: 80,),

                      ],
                    ),
                  ),
                ],
              ),
            );
          },
    );
  }
}

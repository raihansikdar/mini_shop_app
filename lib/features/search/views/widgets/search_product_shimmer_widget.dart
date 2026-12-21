// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:shimmer/shimmer.dart';
//
// class SearchProductShimmerWidget extends StatelessWidget {
//   const SearchProductShimmerWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return GridView.builder(
//       padding: EdgeInsets.all(16.w),
//       itemCount: 6,
//       gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
//         crossAxisCount: 2,
//         crossAxisSpacing: 14.w,
//         mainAxisSpacing: 14.h,
//         childAspectRatio: 0.68,
//       ),
//       itemBuilder: (context, index) {
//         return Shimmer.fromColors(
//           baseColor: Colors.grey.shade300,
//           highlightColor: Colors.grey.shade100,
//           child: Container(
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadius.circular(12.r),
//             ),
//             child: Padding(
//               padding: EdgeInsets.all(10.r),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Expanded(
//                     child: Container(
//                       width: double.infinity,
//                       decoration: BoxDecoration(
//                         color: Colors.white,
//                         borderRadius: BorderRadius.circular(8.r),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: 10.h),
//                   Container(width: 110.w, height: 12.h, color: Colors.white),
//                   SizedBox(height: 6.h),
//                   Container(width: 70.w, height: 14.h, color: Colors.white),
//                 ],
//               ),
//             ),
//           ),
//         );
//       },
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_shimmer/custom_shimmer_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';

class SearchProductShimmerWidget extends StatelessWidget {
  const SearchProductShimmerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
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

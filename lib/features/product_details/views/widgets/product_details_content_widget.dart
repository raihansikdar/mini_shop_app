import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_image_gallery_widget.dart';

class ProductDetailsContentWidget extends StatelessWidget {
  const ProductDetailsContentWidget({super.key, required this.product});

  final ProductDetailsModel product;

  @override
  Widget build(BuildContext context) {
    final price = product.price ?? 0;
    final discountPercentage = product.discountPercentage ?? 0;
    final discountedPrice = price * (1 - discountPercentage / 100);
    final brand = product.brand?.isNotEmpty == true
        ? product.brand!.toUpperCase()
        : (product.category ?? 'PRODUCT').toUpperCase();

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ProductDetailsImageGalleryWidget(
            images: product.images ?? [],
            thumbnail: product.thumbnail,
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(22.w, 24.h, 22.w, 32.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomContainerComponent(
                      padding: EdgeInsets.symmetric(
                        horizontal: 14.w,
                        vertical: 8.h,
                      ),
                      backgroundColor: context.colors.tabBackGroundColor,
                      borderRadius: BorderRadius.circular(30.r),
                      child: CustomText(
                        text: brand,
                        color: context.colors.textSecondaryColor,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                    CustomContainerComponent(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      backgroundColor: const Color(0xFFFFF3DA),
                      borderRadius: BorderRadius.circular(30.r),
                      child: Row(
                        children: [
                          const Icon(Icons.star_rounded,
                              color: Color(0xFFFFA21A)),
                          Gap(4.w),
                          CustomText(
                            text: (product.rating ?? 0).toStringAsFixed(1),
                            color: context.colors.textPrimaryColor,
                            fontSize: 15.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(24.h),
                CustomText(
                  text: product.title ?? 'Product',
                  color: context.colors.textPrimaryColor,
                  fontSize: 30.sp,
                  height: 1.12,
                  fontWeight: FontWeight.bold,
                ),
                Gap(18.h),
                Row(
                  children: [
                    CustomContainerComponent(
                      width: 9.w,
                      height: 9.w,
                      backgroundColor: const Color(0xFF1CA66A),
                      borderRadius: BorderRadius.circular(99.r),
                    ),
                    Gap(8.w),
                    CustomText(
                      text: '${product.stock ?? 0} in stock',
                      color: const Color(0xFF168353),
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                Gap(26.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomText(
                      text: '\$${discountedPrice.toStringAsFixed(2)}',
                      color: const Color(0xFFE52B21),
                      fontSize: 38.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    Gap(12.w),
                    CustomText(
                      text: '\$${price.toStringAsFixed(2)}',
                      color: context.colors.textSecondaryColor,
                      fontSize: 17.sp,
                      decoration: TextDecoration.lineThrough,
                    ),
                    if (discountPercentage > 0) ...[
                      Gap(12.w),
                      CustomContainerComponent(
                        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 7.h),
                        backgroundColor: const Color(0xFFFFECEA),
                        borderRadius: BorderRadius.circular(18.r),
                        child: CustomText(
                          text: '${discountPercentage.toStringAsFixed(0)}% OFF',
                          color: const Color(0xFFC6261D),
                          fontSize: 13.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
                Gap(26.h),
                Divider(color: context.colors.cardBorderColor),
                Gap(18.h),
                CustomText(
                  text: 'Description',
                  color: context.colors.textPrimaryColor,
                  fontSize: 20.sp,
                  fontWeight: FontWeight.bold,
                ),
                Gap(12.h),
                CustomText(
                  text: product.description ?? 'No description available.',
                  color: context.colors.textSecondaryColor,
                  fontSize: 17.sp,
                  height: 1.65,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

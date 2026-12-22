import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_image_gallery_widget.dart';

class ProductDetailsContentWidget extends StatelessWidget {
  const ProductDetailsContentWidget({
    super.key,
    required this.product,
    this.initialThumbnail,
    this.initialImages = const [],
  });

  final ProductDetailsModel product;
  final String? initialThumbnail;
  final List<String> initialImages;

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
            images: initialImages,
            thumbnail: initialThumbnail,
            id: product.id,
          ),
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 6.h, 12.w, 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    CustomContainerComponent(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      backgroundColor: context.colors.cardBorderColor,                      borderRadius: BorderRadius.circular(30.r),
                      child: CustomText(
                        text: brand,
                        color: context.colors.textSecondaryColor,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.1,
                      ),
                    ),
                    CustomContainerComponent(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 4.h,
                      ),
                      backgroundColor: context.colors.cardBorderColor,
                      borderRadius: BorderRadius.circular(30.r),
                      child: Row(
                        children: [
                           Icon(Icons.star_rounded, color: Color(0xFFFFA21A),size: 15.sp,),
                          Gap(4.w),
                          CustomText(
                            text: (product.rating ?? 0).toStringAsFixed(1),
                            color: context.colors.textPrimaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.bold,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                Gap(6.h),
                CustomText(
                  text: product.title ?? 'Product',
                  color: context.colors.textPrimaryColor,
                  fontSize: 20.sp,
                  height: 1.12,
                  fontWeight: FontWeight.bold,
                ),
                Gap(6.h),
                Row(
                  children: [
                    CustomContainerComponent(
                      width: 9.w,
                      height: 9.w,
                      backgroundColor: const Color(0xFF1CA66A),
                      borderRadius: BorderRadius.circular(99.r),
                    ),
                    Gap(4.w),
                    CustomText(
                      text: '${product.stock ?? 0} in stock',
                      color: const Color(0xFF168353),
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ],
                ),
                Gap(6.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    CustomText(
                      text: '\$${discountedPrice.toStringAsFixed(2)}',
                      color: const Color(0xFFE52B21),
                      fontSize: 24.sp,
                      fontWeight: FontWeight.bold,
                    ),
                    Gap(12.w),
                    CustomText(
                      text: '\$${price.toStringAsFixed(2)}',
                      color: context.colors.textSecondaryColor,
                      fontSize: 14.sp,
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
                          fontSize: 11.sp,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ],
                ),
                Divider(color: context.colors.cardBorderColor),
                CustomText(
                  text: 'Description',
                  color: context.colors.textPrimaryColor,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.bold,

                ),
                Gap(4.h),
                CustomText(
                  text: product.description ?? 'No description available.',
                  color: context.colors.textSecondaryColor,
                  fontSize: 14.sp,
                  height: 1.55,
                  maxLines: 10,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

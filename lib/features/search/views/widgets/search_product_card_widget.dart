import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/core/component/cached_network_image/cached_network_image_component.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/utility/style/colors/app_colors.dart';
import 'package:mini_shop_app/features/search/model/search_model.dart';

class SearchProductCardWidget extends StatelessWidget {
  const SearchProductCardWidget({super.key, required this.product});

  final Products product;

  @override
  Widget build(BuildContext context) {
    return CustomContainerComponent(
      backgroundColor: context.colors.cardColor,
      borderRadius: BorderRadius.circular(12.r),
      border: Border.all(color: context.colors.cardBorderColor.withValues(alpha: 0.6)),
      child: Stack(
        children: [
          GestureDetector(
            onTap: () => context.push(
              RoutesPath.productDetailsScreen,
              extra: {
                'id': product.id,
                'thumbnail': product.thumbnail,
                'images': product.images ?? <String>[],
              },
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: CustomContainerComponent(
                    width: double.infinity,
                    backgroundColor: context.colors.primaryColor.withValues(alpha: 0.08),
                    child: product.thumbnail == null || product.thumbnail!.isEmpty
                        ? Icon(Icons.image_outlined, size: 42.w)
                        : CachedNetworkImageComponent(
                            imageUrl: product.thumbnail!,
                            fit: BoxFit.contain,
                            aspectRatio: 1,
                            borderRadius: BorderRadius.circular(12.r),
                          ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(12.w, 6.h, 12.w, 6.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        text: product.title ?? 'Product',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                      SizedBox(height: 4.h),
                      CustomText(
                        text: '\$${(product.price ?? 0).toStringAsFixed(2)}',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: context.colors.textPrimaryColor,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            right: 0,
            bottom: 0,
            child: CustomContainerComponent(
              backgroundColor: context.colors.primaryColor,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12.r),
                bottomRight: Radius.circular(12.r),
              ),
              child: Padding(
                padding: EdgeInsets.all(4.r),
                child: Icon(Icons.add, color: AppColors.whiteColor),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

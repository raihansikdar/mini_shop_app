import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/core/component/cached_network_image/cached_network_image_component.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_stepper/custom_stepper.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/utility/style/colors/app_colors.dart';
import 'package:mini_shop_app/features/cart/riverpod/cart_provider.dart';

class CartScreen extends ConsumerWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final items = ref.watch(cartProvider);
    final cart = ref.read(cartProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Your cart'),
        centerTitle: false,
      ),
      body: items.isEmpty
          ? Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.shopping_bag_outlined,
                    size: 56.w,
                    color: context.colors.textSecondaryColor.withValues(alpha: 0.55),
                  ),
                  SizedBox(height: 12.h),
                  Text(
                    'Your cart is empty',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          color: context.colors.textSecondaryColor,
                          fontWeight: FontWeight.w600,
                        ),
                  ),
                ],
              ),
            )
          : Column(
              children: [
                Expanded(
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 20.h),
                    itemCount: items.length,
                    separatorBuilder: (_, __) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      final item = items[index];
                      final product = item.product;
                      return CustomContainerComponent(
                        padding: EdgeInsets.all(12.w),
                        backgroundColor: context.colors.cardColor,
                        borderRadius: BorderRadius.circular(18.r),
                        border: Border.all(
                          color: context.colors.cardBorderColor.withValues(alpha: 0.7),
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.035),
                            blurRadius: 14.r,
                            offset: Offset(0, 5.h),
                          ),
                        ],
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            CustomContainerComponent(
                              width: 84.w,
                              height: 92.h,
                              padding: EdgeInsets.all(6.w),
                              backgroundColor: context.colors.tabBackGroundColor,
                              borderRadius: BorderRadius.circular(14.r),
                              child: product.thumbnail?.isNotEmpty == true
                                  ? CachedNetworkImageComponent(
                                      imageUrl: product.thumbnail!,
                                      width: 72.w,
                                      height: 80.h,
                                      aspectRatio: 1,
                                      fit: BoxFit.contain,
                                      showLoadingIndicator: false,
                                    )
                                  : Icon(
                                      Icons.image_outlined,
                                      color: context.colors.textSecondaryColor,
                                    ),
                            ),
                            SizedBox(width: 12.w),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          product.title ?? 'Product',
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                          style: Theme.of(context)
                                              .textTheme
                                              .titleSmall
                                              ?.copyWith(fontWeight: FontWeight.w600),
                                        ),
                                      ),
                                      SizedBox(width: 4.w),
                                      InkWell(
                                        borderRadius: BorderRadius.circular(20.r),
                                        onTap: () => cart.remove(product.id!),
                                        child: Padding(
                                          padding: EdgeInsets.all(4.r),
                                          child: Icon(
                                            Icons.delete_outline_rounded,
                                            size: 20.w,
                                            color: context.colors.textSecondaryColor,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  SizedBox(height: 5.h),
                                  Text(
                                    '\$${item.lineTotal.toStringAsFixed(2)}',
                                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                          fontWeight: FontWeight.bold,
                                          color: context.colors.primaryColor,
                                        ),
                                  ),
                                  CustomStepper(
                                    key: ValueKey(product.id),
                                    lowerLimit: 1,
                                    upperLimit: (product.stock ?? 999)
                                        .clamp(item.quantity, 999)
                                        .toInt(),
                                    stepValue: 1,
                                    value: item.quantity,
                                    onChange: (value) =>
                                        cart.setQuantity(product.id!, value),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
                SafeArea(
                  top: false,
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                    child: SizedBox(
                      width: double.infinity,
                      height: 52.h,
                      child: ElevatedButton(
                        onPressed: () => context.push(RoutesPath.checkoutScreen),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: context.colors.primaryColor,
                          foregroundColor: AppColors.whiteColor,
                          elevation: 3,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        child: const Text('Continue to checkout'),
                      ),
                    ),
                  ),
                ),
              ],
            ),
    );
  }
}

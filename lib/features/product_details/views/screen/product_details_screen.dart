import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/core/component/custom_button/custom_button_component.dart';
import 'package:mini_shop_app/core/component/custom_stepper/custom_stepper.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';
import 'package:mini_shop_app/core/services/internet_service/offline_screen.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_content_shimmer_widget.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/features/product_details/riverpod/product_details_provider.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_content_widget.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_image_gallery_widget.dart';
import 'package:mini_shop_app/features/cart/riverpod/cart_provider.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  const ProductDetailsScreen({
    super.key,
    required this.productId,
    this.initialThumbnail,
    this.initialImages = const [],
  });

  final int productId;
  final String? initialThumbnail;
  final List<String> initialImages;

  @override
  ConsumerState<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  int _selectedQuantity = 1;

  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref.read(productDetailsProvider.notifier).getProductDetails(id: widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final productDetailsAsync = ref.watch(productDetailsProvider);
    final cartItemCount = ref.watch(cartProvider).fold<int>(0, (sum, item) => sum + item.quantity);


    final product = productDetailsAsync.asData?.value;
    final unitPrice = product == null
        ? 0.0
        : (product.price ?? 0) * (1 - (product.discountPercentage ?? 0) / 100);
    final maxQuantity = (product?.stock ?? 999).clamp(1, 999).toInt();
    if (_selectedQuantity > maxQuantity) _selectedQuantity = maxQuantity;

    return Scaffold(

      bottomNavigationBar: product == null
          ? null
          : SafeArea(
              top: false,
              child: Container(
                padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 12.h),
                decoration: BoxDecoration(
                  color: context.colors.cardColor,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(24.r)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.08),
                      blurRadius: 18.r,
                      offset: Offset(0, -4.h),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    CustomContainerComponent(
                      height: 40.h,
                      padding: EdgeInsets.symmetric(horizontal: 10.w),
                      backgroundColor: context.colors.cardBorderColor,
                      child: CustomStepper(
                        key: ValueKey('details-quantity-${product.id}'),
                        lowerLimit: 1,
                        upperLimit: maxQuantity,
                        stepValue: 1,
                        value: _selectedQuantity,
                        onChange: (value) => setState(() => _selectedQuantity = value),
                      ),
                    ),
                   Gap(20.w),
                    Expanded(
                      child: SizedBox(
                        height: 40.h,

                        child: CustomButtonComponent(
                          onTap: () {
                            ref.read(cartProvider.notifier).add(
                                  product,
                                  quantity: _selectedQuantity,
                                );
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text('${product.title ?? 'Product'} added to cart'),
                              ),
                            );
                          },
                          prefixIcon: const Icon(Icons.shopping_bag_outlined, color: Colors.white),
                          text: 'Add to Cart \$${(unitPrice * _selectedQuantity).toStringAsFixed(2)}',
                          backgroundColor: context.colors.primaryColor,
                          textColor: Colors.white,
                          fontWeight: FontWeight.w600,
                          height: 52.h,
                          borderRadius: 14.r,
                          width: double.infinity,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
      body: Column(
        children: [
          CustomContainerComponent(
            padding: EdgeInsets.only(
              top: MediaQuery.paddingOf(context).top,
              left: 12.w,
              right: 12.w
            ),

            backgroundColor: context.colors.primaryColor.withValues(alpha: 0.08),
            child: Row(
              children: [
                CustomContainerComponent(
                  backgroundColor: context.colors.cardColor,
                  border: Border.all(color: context.colors.cardBorderColor),
                  borderRadius: BorderRadius.circular(999.r),
                  onTap: (){
                    Navigator.pop(context);
                  },
                  child: Center(
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Icon(Icons.arrow_back_ios_new_outlined),
                    ),
                  ),
                ) ,
                Spacer(),
                InkWell(
                  borderRadius: BorderRadius.circular(999.r),
                  onTap: () => context.push(RoutesPath.cartScreen),
                  child: Stack(
                    clipBehavior: Clip.none,
                    children: [
                      CustomContainerComponent(
                        backgroundColor: context.colors.cardColor,
                        border: Border.all(color: context.colors.cardBorderColor),
                        borderRadius: BorderRadius.circular(999.r),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Icon(Icons.shopping_cart),
                        ),
                      ),
                      if (cartItemCount > 0)
                        Positioned(
                          right: -5.w,
                          top: -5.h,
                          child: Container(
                            padding: EdgeInsets.all(4.r),
                            decoration: const BoxDecoration(color: Colors.red, shape: BoxShape.circle),
                            constraints: BoxConstraints(minWidth: 18.w, minHeight: 18.w),
                            child: Text('$cartItemCount', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 10.sp)),
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          productDetailsAsync.when(
            loading: () => Expanded(
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ProductDetailsImageGalleryWidget(
                      images: widget.initialImages,
                      thumbnail: widget.initialThumbnail,
                      id: widget.productId,
                    ),
                    const ProductDetailsContentShimmerWidget(),
                  ],
                ),
              ),
            ),
            error: (error, stackTrace) {
              if (error is NoInternetException) {
                return Expanded(
                  child: OfflineScreen(
                    onPressed: () {
                      ref
                          .read(productDetailsProvider.notifier)
                          .getProductDetails(id: widget.productId);
                    },
                  ),
                );
              }

              return Center(
                child: Padding(
                padding: EdgeInsets.all(24.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(Icons.error_outline, size: 42),
                    SizedBox(height: 12.h),
                    const Text('Could not load product details'),
                    SizedBox(height: 12.h),
                    ElevatedButton(
                      onPressed: () => ref.read(productDetailsProvider.notifier).getProductDetails(id: widget.productId),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
                ),
              );
            },
            data: (product) => Expanded(
              child: ProductDetailsContentWidget(
                product: product,
                initialThumbnail: widget.initialThumbnail,
                initialImages: widget.initialImages,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

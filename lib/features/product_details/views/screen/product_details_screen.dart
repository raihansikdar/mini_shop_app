import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_container/custom_container_component.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_content_shimmer_widget.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/features/product_details/riverpod/product_details_provider.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_content_widget.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_image_gallery_widget.dart';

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

    return Scaffold(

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
                CustomContainerComponent(
                  backgroundColor: context.colors.cardColor,
                  borderRadius: BorderRadius.circular(999.r),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Icon(Icons.shopping_cart),
                  ),
                )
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
            error: (error, stackTrace) => Center(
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
            ),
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

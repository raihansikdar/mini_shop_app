import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/features/product_details/riverpod/product_details_provider.dart';
import 'package:mini_shop_app/features/product_details/views/widgets/product_details_content_widget.dart';

class ProductDetailsScreen extends ConsumerStatefulWidget {
  const ProductDetailsScreen({super.key, required this.productId});

  final int productId;

  @override
  ConsumerState<ProductDetailsScreen> createState() =>
      _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends ConsumerState<ProductDetailsScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      ref
          .read(productDetailsProvider.notifier)
          .getProductDetails(id: widget.productId);
    });
  }

  @override
  Widget build(BuildContext context) {
    final productDetailsAsync = ref.watch(productDetailsProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Product Details')),
      body: productDetailsAsync.when(
        loading: () => const Center(child: CircularProgressIndicator()),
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
                  onPressed: () => ref
                      .read(productDetailsProvider.notifier)
                      .getProductDetails(id: widget.productId),
                  child: const Text('Retry'),
                ),
              ],
            ),
          ),
        ),
        data: (product) => ProductDetailsContentWidget(product: product),
      ),
    );
  }
}

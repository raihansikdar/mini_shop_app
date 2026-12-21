import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/features/home/riverpod/products_provider.dart';
import 'package:mini_shop_app/features/home/views/widgets/product_card_widget.dart';
import 'package:mini_shop_app/features/home/views/widgets/product_shimmer_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        centerTitle: false,
      ),

      body: productsAsync.when(
        loading: () => const ProductShimmerWidget(),
        error: (error, stackTrace) => const Center(
          child: CustomText(text: 'Could not load products'),
        ),
        data: (products) {

          if(products.isEmpty){
           return const Center(child: CustomText(text: 'No products available'));
          }
            return GridView.builder(
                padding: EdgeInsets.all(16.w),
                itemCount: products.length,
                gridDelegate:  SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 14.w,
                  mainAxisSpacing: 14.h,
                  childAspectRatio: 0.68,
                ),
                itemBuilder: (context, index) => ProductCardWidget(
                  product: products[index],
                ),
              );
        }
      ),
    );
  }
}



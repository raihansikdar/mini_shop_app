import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/component/custom_text_form_field/custom_text_form_field_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/features/category/riverpod/category_list/category_provider.dart';
import 'package:mini_shop_app/features/home/riverpod/products_provider.dart';
import 'package:mini_shop_app/features/home/views/widgets/category_list_widget.dart';
import 'package:mini_shop_app/features/home/views/widgets/product_card_widget.dart';
import 'package:mini_shop_app/features/home/views/widgets/product_shimmer_widget.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productsAsync = ref.watch(productProvider);
    final categoriesAsync = ref.watch(categoryProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Shop'),
        centerTitle: false,
      ),

      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w,vertical: 8.h),
            child: CustomTextFormFieldComponent(
              readOnly: true,
              onTap: () => context.push(RoutesPath.searchScreen),
              prefixIcon: Icon(Icons.search,color: context.colors.textSecondaryColor,),
              hintText: "Search product...",
            ),
          ),
          SizedBox(
            height: 30.h,
            child: categoriesAsync.when(
              loading: () => const SizedBox.shrink(),
              error: (error, stackTrace) => const SizedBox.shrink(),
              data: (categories) => ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 12.w),
                scrollDirection: Axis.horizontal,
                itemCount: categories.length + 1,
                separatorBuilder: (context, index) => SizedBox(width: 8.w),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return const CategoryListWidget(name: 'All');
                  }
                  return CategoryListWidget(category: categories[index - 1]);
                },
              ),
            ),
          ),
          productsAsync.when(
            loading: () => const ProductShimmerWidget(),
            error: (error, stackTrace) => const Center(
              child: CustomText(text: 'Could not load products'),
            ),
            data: (products) {

              if(products.isEmpty){
               return const Center(child: CustomText(text: 'No products available'));
              }
                return Expanded(
                  child: GridView.builder(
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
                    ),
                );
            }
          ),
        ],
      ),
    );
  }
}



import 'package:flutter/material.dart';
import 'package:gap/gap.dart';
import 'package:go_router/go_router.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/component/custom_text_form_field/custom_text_form_field_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';
import 'package:mini_shop_app/core/services/internet_service/offline_screen.dart';
import 'package:mini_shop_app/core/utility/common_riverpod/theme/theme_provider.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/features/category/riverpod/category_list/category_provider.dart';
import 'package:mini_shop_app/features/category/riverpod/category_product/category_product_provider.dart';
import 'package:mini_shop_app/features/home/model/products_model.dart' as home;
import 'package:mini_shop_app/features/home/riverpod/products_provider.dart';
import 'package:mini_shop_app/features/home/views/widgets/category_list_widget.dart';
import 'package:mini_shop_app/features/home/views/widgets/product_card_widget.dart';
import 'package:mini_shop_app/features/home/views/widgets/product_shimmer_widget.dart';
import 'package:mini_shop_app/gen/assets.gen.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  String? _selectedCategorySlug;
  final ScrollController _productsScrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _productsScrollController.addListener(_loadMoreProducts);
  }

  void _loadMoreProducts() {
    if (_selectedCategorySlug != null || !_productsScrollController.hasClients) return;

    final position = _productsScrollController.position;
    if (position.extentAfter < 400) {
      ref.read(productProvider.notifier).getProductsList(loadMore: true);
    }
  }

  @override
  void dispose() {
    _productsScrollController
      ..removeListener(_loadMoreProducts)
      ..dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final productsAsync = ref.watch(productProvider);
    final categoriesAsync = ref.watch(categoryProvider);
    final categoryProductsAsync = _selectedCategorySlug == null
        ? null
        : ref.watch(categoryProductProvider).whenData(
            (categoryProductModel) => (categoryProductModel.products ?? [])
                .map((product) => home.Products.fromJson(product.toJson()))
                .toList(),
          );
    final allProductsAsync = productsAsync.whenData((model) => model.products ?? []);
    final displayedProductsAsync = categoryProductsAsync ?? allProductsAsync;
    final displayedProducts = displayedProductsAsync.asData?.value ??
        (_selectedCategorySlug == null
            ? ref.read(productProvider.notifier).loadedData?.products
            : null) ??
        [];

    if (categoriesAsync.error is NoInternetException ||
        displayedProductsAsync.error is NoInternetException) {
      return Scaffold(
        body: OfflineScreen(
          onPressed: () {
            ref.read(categoryProvider.notifier).getCategoriesList();
            if (_selectedCategorySlug == null) {
              ref.read(productProvider.notifier).getProductsList();
            } else {
              ref.read(categoryProductProvider.notifier).getCategoryProducts(
                    slug: _selectedCategorySlug!,
                  );
            }
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title:  CustomText(text: 'Mini Shop',fontSize: 24.sp,),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => ref.read(themeProvider.notifier).changeTheme(),
            icon: Icon(
              ref.watch(themeProvider) == ThemeMode.dark
                  ? Icons.dark_mode_outlined
                  : Icons.light_mode_outlined
            ),
          ),
        ],
      ),

      body: Column(
        children: [

          Stack(
            children: [
              Image.asset(Assets.images.chair1.path,height: 280,width: double.infinity,),
              Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Column(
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

                  Padding(
                    padding:  EdgeInsets.symmetric(horizontal: 12.w),
                    child: SizedBox(
                      height: 30.h,
                      child: categoriesAsync.when(
                        loading: () => const SizedBox.shrink(),
                        error: (error, stackTrace) => const SizedBox.shrink(),
                        data: (categories) => ListView.separated(
                          padding: EdgeInsets.symmetric(horizontal: 0.w),
                          scrollDirection: Axis.horizontal,
                          itemCount: categories.length + 1,
                          separatorBuilder: (context, index) => SizedBox(width: 8.w),
                          itemBuilder: (context, index) {
                            if (index == 0) {
                              return CategoryListWidget(
                                name: 'All',
                                isSelected: _selectedCategorySlug == null,
                                onTap: () => setState(() => _selectedCategorySlug = null),
                              );
                            }
                            final category = categories[index - 1];
                            return CategoryListWidget(
                              category: category,
                              isSelected: _selectedCategorySlug == category.slug,
                              onTap: () {
                                setState(() => _selectedCategorySlug = category.slug);
                                ref.read(categoryProductProvider.notifier).getCategoryProducts(
                                  slug: category.slug ?? '',
                                );
                              },
                            );
                          },
                        ),
                      ),
                    ),
                  ),
                ],
              ))
            ],
          ),

          Gap(5.h),
          if (displayedProductsAsync.isLoading && displayedProducts.isEmpty)
            const Expanded(child: ProductShimmerWidget())
          else if (displayedProductsAsync.hasError && displayedProducts.isEmpty)
            const Expanded(
              child: Center(child: CustomText(text: 'Could not load products')),
            )
          else if (displayedProducts.isEmpty)
            const Expanded(
              child: Center(child: CustomText(text: 'No products available')),
            )
          else
            Expanded(
              child: Builder(
                builder: (context) {
                  final isAllProducts = _selectedCategorySlug == null;
                  final productsNotifier = ref.read(productProvider.notifier);
                  final showLoadingFooter = isAllProducts && productsNotifier.isLoadingMore;
                  final showEndFooter = isAllProducts &&
                      !productsNotifier.isLoadingMore &&
                      !productsNotifier.hasMore;

                  return CustomScrollView(
                    controller: isAllProducts ? _productsScrollController : null,
                    slivers: [
                      SliverPadding(
                        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                        sliver: SliverGrid(
                          delegate: SliverChildBuilderDelegate(
                            (context, index) => ProductCardWidget(
                              product: displayedProducts[index],
                            ),
                            childCount: displayedProducts.length,
                          ),
                          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            crossAxisSpacing: 14.w,
                            mainAxisSpacing: 14.h,
                            childAspectRatio: 0.68,
                          ),
                        ),
                      ),
                      if (showLoadingFooter)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.h),
                            child: const Center(child: CircularProgressIndicator()),
                          ),
                        ),
                      if (showEndFooter)
                        SliverToBoxAdapter(
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 20.h),
                            child: Center(
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 10.h,
                                ),
                                decoration: BoxDecoration(
                                  color: context.colors.cardColor,
                                  borderRadius: BorderRadius.circular(24.r),
                                  border: Border.all(
                                    color: context.colors.cardBorderColor,
                                  ),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons.check_circle_outline_rounded,
                                      size: 18.sp,
                                      color: context.colors.textSecondaryColor,
                                    ),
                                    SizedBox(width: 8.w),
                                    Text(
                                      'You’ve seen all products',
                                      style: TextStyle(
                                        color: context.colors.textSecondaryColor,
                                        fontSize: 13.sp,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      SliverToBoxAdapter(
                        child: SizedBox(
                          height: 16.h + MediaQuery.paddingOf(context).bottom,
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
        ],
      ),
    );
  }
}



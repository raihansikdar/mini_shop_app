import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mini_shop_app/config/routes/routes_path.dart';
import 'package:mini_shop_app/core/component/custom_text/custom_text.dart';
import 'package:mini_shop_app/core/component/custom_text_form_field/custom_text_form_field_component.dart';
import 'package:mini_shop_app/core/component/custom_shimmer/custom_shimmer_component.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/services/internet_service/offline_screen.dart';
import 'package:mini_shop_app/core/utility/common_riverpod/theme/theme_provider.dart';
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
    if (_productsScrollController.position.extentAfter < 400) {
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
            (model) => (model.products ?? [])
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
    final isLoadingProducts = displayedProductsAsync.isLoading && displayedProducts.isEmpty;
    final productsNotifier = ref.read(productProvider.notifier);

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
        title: CustomText(text: 'Mini Shop', fontSize: 24.sp),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => ref.read(themeProvider.notifier).changeTheme(),
            icon: Icon(ref.watch(themeProvider) == ThemeMode.dark
                ? Icons.dark_mode_outlined
                : Icons.light_mode_outlined),
          ),
        ],
      ),
      body: CustomScrollView(
        controller: _selectedCategorySlug == null ? _productsScrollController : null,
        slivers: [
          SliverToBoxAdapter(
            child: Stack(
              children: [
                if (isLoadingProducts)
                  SizedBox(
                    height: 230.h,
                    width: double.infinity,
                    child: const PhotoShimmer(
                      height: 230,
                      width: double.infinity,
                      borderRadius: BorderRadius.zero,
                    ),
                  )
                else
                  CarouselSlider(
                    options: CarouselOptions(
                      height: 230.h,
                      viewportFraction: 1,
                      autoPlay: true,
                      autoPlayInterval: const Duration(seconds: 3),
                      autoPlayAnimationDuration: const Duration(milliseconds: 800),
                      autoPlayCurve: Curves.easeInOut,
                      pauseAutoPlayOnTouch: true,
                    ),
                    items: [
                      Assets.images.chair1,
                      Assets.images.mackUp,
                      Assets.images.perfume,
                    ].map((image) => SizedBox(
                          width: MediaQuery.sizeOf(context).width,
                          child: Image.asset(image.path, fit: BoxFit.cover),
                        )).toList(),
                  ),
                Positioned(
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
                        child: CustomTextFormFieldComponent(
                          readOnly: true,
                          onTap: () => context.push(RoutesPath.searchScreen),
                          prefixIcon: Icon(Icons.search, color: context.colors.textSecondaryColor),
                          hintText: 'Search product...',
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: SizedBox(
                          height: 30.h,
                          child: categoriesAsync.when(
                            loading: () => _CategoryShimmer(),
                            error: (error, stackTrace) => const SizedBox.shrink(),
                            data: (categories) => ListView.separated(
                              padding: EdgeInsets.zero,
                              scrollDirection: Axis.horizontal,
                              itemCount: categories.length + 1,
                              separatorBuilder: (_, __) => SizedBox(width: 8.w),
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
                      SizedBox(height: 8.h),
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (isLoadingProducts)
            SliverToBoxAdapter(child: ProductShimmerWidget())
          else if (displayedProductsAsync.hasError && displayedProducts.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CustomText(text: 'Could not load products')),
            )
          else if (displayedProducts.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(child: CustomText(text: 'No products available')),
            )
          else ...[
            SliverPadding(
              padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
              sliver: SliverGrid(
                delegate: SliverChildBuilderDelegate(
                  (context, index) => ProductCardWidget(product: displayedProducts[index]),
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
            if (_selectedCategorySlug == null && productsNotifier.isLoadingMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: const Center(child: CircularProgressIndicator()),
                ),
              ),
            if (_selectedCategorySlug == null &&
                !productsNotifier.isLoadingMore &&
                !productsNotifier.hasMore)
              SliverToBoxAdapter(
                child: Padding(
                  padding: EdgeInsets.symmetric(vertical: 20.h),
                  child: Center(
                    child: Text(
                      'You’ve seen all products',
                      style: TextStyle(
                        color: context.colors.textSecondaryColor,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ),
              ),
          ],
          SliverToBoxAdapter(
            child: SizedBox(height: 16.h + MediaQuery.paddingOf(context).bottom),
          ),
        ],
      ),
    );
  }
}

class _CategoryShimmer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      scrollDirection: Axis.horizontal,
      itemCount: 4,
      separatorBuilder: (_, __) => SizedBox(width: 8.w),
      itemBuilder: (context, index) => CustomShimmerComponent(
        height: 30.h,
        width: 72.w,
        borderRadius: BorderRadius.circular(20.r),
      ),
    );
  }
}


import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:mini_shop_app/core/component/custom_text_form_field/custom_text_form_field_component.dart';
import 'package:mini_shop_app/core/helper/extension/theme_extension.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';
import 'package:mini_shop_app/core/services/internet_service/offline_screen.dart';
import 'package:mini_shop_app/features/home/riverpod/products_provider.dart';
import 'package:mini_shop_app/features/search/model/search_model.dart' as search;
import 'package:mini_shop_app/features/search/riverpod/search_provider.dart';
import 'package:mini_shop_app/features/search/views/widgets/search_product_grid_widget.dart';
import 'package:mini_shop_app/features/search/views/widgets/search_product_shimmer_widget.dart';

class SearchScreen extends ConsumerStatefulWidget {
  const SearchScreen({super.key});

  @override
  ConsumerState<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends ConsumerState<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  Timer? _debounce;

  void _onSearchChanged(String text) {
    _debounce?.cancel();
    setState(() {});
    if (text.trim().isEmpty) return;

    _debounce = Timer(const Duration(milliseconds: 500), () {
      ref.read(searchProvider.notifier).searchProducts(text: text.trim());
    });
  }

  @override
  void dispose() {
    _debounce?.cancel();
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final searchState = ref.watch(searchProvider);
    final productsState = ref.watch(productProvider);
    final isShowingDefaultProducts = _searchController.text.trim().isEmpty;
    final requestError = isShowingDefaultProducts ? productsState.error : searchState.error;

    if (requestError is NoInternetException) {
      return Scaffold(
        appBar: AppBar(title: const Text('Search products')),
        body: OfflineScreen(
          onPressed: () {
            if (isShowingDefaultProducts) {
              ref.read(productProvider.notifier).getProductsList();
            } else {
              ref.read(searchProvider.notifier).searchProducts(
                    text: _searchController.text.trim(),
                  );
            }
          },
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('Search products')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
            child: CustomTextFormFieldComponent(
              controller: _searchController,
              onChanged: _onSearchChanged,
              hintText: 'Search product...',
              prefixIcon: Icon(
                Icons.search,
                color: context.colors.textSecondaryColor,
              ),
            ),
          ),
          Expanded(
            child: isShowingDefaultProducts
                ? productsState.when(
                    loading: () => const SearchProductShimmerWidget(),
                    error: (error, stackTrace) => const Center(
                      child: Text('Could not load products'),
                    ),
                      data: (productsModel) {
                        final products = productsModel.products ?? [];
                      if (products.isEmpty) {
                        return const Center(child: Text('No products available'));
                      }
                      return SearchProductGridWidget(
                        products: products
                            .map((product) => search.Products.fromJson(product.toJson()))
                            .toList(),
                      );
                    },
                  )
                : searchState.when(
              loading: () => const SearchProductShimmerWidget(),
              error: (error, stackTrace) => const Center(
                child: Text('Could not search products'),
              ),
              data: (searchModel) {
                final products = searchModel.products ?? [];
                if (products.isEmpty) {
                  return const Center(child: Text('No products found'));
                }
                return SearchProductGridWidget(products: products);
              },
            ),
          ),
        ],
      ),
    );
  }
}

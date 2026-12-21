import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/category/model/category_product_model.dart';
import 'package:mini_shop_app/features/category/repository/category_product/category_product_repository.dart';

class CategoryProductNotifier extends StateNotifier<AsyncValue<CategoryProductModel>> {
  final CategoryProductRepository _categoryProductRepository;

  CategoryProductNotifier(this._categoryProductRepository) : super(const AsyncLoading());

  Future<void> getCategoryProducts({required String slug}) async {
    state = const AsyncLoading();
    try {
      final response = await _categoryProductRepository.getCategoryProducts(
        slug: slug,
      );
      state = AsyncData(response);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

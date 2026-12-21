import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/category/model/category_model.dart';
import 'package:mini_shop_app/features/category/repository/category_list/category_repository.dart';

class CategoryNotifier extends StateNotifier<AsyncValue<List<CategoryListModel>>> {
  final CategoryRepository _categoryRepository;

  CategoryNotifier(this._categoryRepository) : super(const AsyncLoading()) {
    getCategoriesList();
  }

  Future<void> getCategoriesList() async {
    state = const AsyncLoading();
    try {
      final response = await _categoryRepository.getCategories();
      state = AsyncData(response);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

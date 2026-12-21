import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/category/model/category_model.dart';
import 'package:mini_shop_app/features/category/repository/category_list/category_repository.dart';
import 'package:mini_shop_app/features/category/repository/category_list/category_repository_impl.dart';
import 'package:mini_shop_app/features/category/riverpod/category_list/category_notifier.dart';

final _categoryRepositoryProvider = Provider<CategoryRepository>((ref) {
  return CategoryRepositoryImpl();
});

final categoryProvider = StateNotifierProvider<CategoryNotifier, AsyncValue<List<CategoryListModel>>>((ref) {
  final repository = ref.watch(_categoryRepositoryProvider);
  return CategoryNotifier(repository);
});

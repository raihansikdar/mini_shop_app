import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/category/model/category_product_model.dart';
import 'package:mini_shop_app/features/category/repository/category_product/category_product_repository.dart';
import 'package:mini_shop_app/features/category/repository/category_product/category_product_repository_impl.dart';
import 'package:mini_shop_app/features/category/riverpod/category_product/category_product_notifier.dart';

final _categoryProductRepositoryProvider = Provider<CategoryProductRepository>((ref) {
  return CategoryProductRepositoryImpl();
});

final categoryProductProvider = StateNotifierProvider<CategoryProductNotifier,
    AsyncValue<CategoryProductModel>>((ref) {
  final repository = ref.watch(_categoryProductRepositoryProvider);
  return CategoryProductNotifier(repository);
});

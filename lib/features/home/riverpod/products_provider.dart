import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/home/model/products_model.dart';
import 'package:mini_shop_app/features/home/repository/products_repository.dart';
import 'package:mini_shop_app/features/home/repository/products_repository_impl.dart';
import 'package:mini_shop_app/features/home/riverpod/products_notifier.dart';

final _productsRepositoryProvider = Provider<ProductsRepository>((ref) {
  return ProductsRepositoryImpl();
});

final productProvider = StateNotifierProvider<ProductsNotifier, AsyncValue<List<Products>>>((ref) {
  final repository = ref.watch(_productsRepositoryProvider);
  return ProductsNotifier(repository);
});


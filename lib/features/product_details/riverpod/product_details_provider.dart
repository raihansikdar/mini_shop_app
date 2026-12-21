import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';
import 'package:mini_shop_app/features/product_details/repository/product_details_repository.dart';
import 'package:mini_shop_app/features/product_details/repository/product_details_repository_impl.dart';
import 'package:mini_shop_app/features/product_details/riverpod/product_details_notifier.dart';

final _productDetailsRepositoryProvider = Provider<ProductDetailsRepository>((ref) {
  return ProductDetailsRepositoryImpl();
});

final productDetailsProvider = StateNotifierProvider<ProductDetailsNotifier, AsyncValue<ProductDetailsModel>>((ref) {
  final repository = ref.watch(_productDetailsRepositoryProvider);
  return ProductDetailsNotifier(repository);
});

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';
import 'package:mini_shop_app/features/product_details/repository/product_details_repository.dart';

class ProductDetailsNotifier extends StateNotifier<AsyncValue<ProductDetailsModel>> {
  final ProductDetailsRepository _productDetailsRepository;

  ProductDetailsNotifier(this._productDetailsRepository) : super(const AsyncLoading());

  Future<void> getProductDetails({required int id}) async {
    state = const AsyncLoading();
    try {
      final response = await _productDetailsRepository.getProductDetails(id: id);
      state = AsyncData(response);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

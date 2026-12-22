import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/home/model/products_model.dart';
import 'package:mini_shop_app/features/home/repository/products_repository.dart';

class ProductsNotifier extends StateNotifier<AsyncValue<ProductsModel>> {
  final ProductsRepository _productsRepository;
  static const int _itemsPerPage = 10;
  int _skip = 0;
  bool _isLoadingMore = false;
  bool _hasMore = true;
  ProductsModel? _lastLoadedData;

  bool get isLoadingMore => _isLoadingMore;
  bool get hasMore => _hasMore;
  ProductsModel? get loadedData => _lastLoadedData;

  ProductsNotifier(this._productsRepository) : super(const AsyncLoading()) {
    getProductsList();
  }

  Future<void> getProductsList({bool loadMore = false}) async {
    final previousData = _lastLoadedData ?? state.asData?.value;
    if (loadMore) {
      if (_isLoadingMore || !_hasMore || state.isLoading || state.hasError) return;
      _isLoadingMore = true;
      state = const AsyncLoading();
    } else {
      _skip = 0;
      _hasMore = true;
      _isLoadingMore = false;
      _lastLoadedData = null;
      state = const AsyncLoading();
    }

    final requestSkip = _skip;
    try {
      final response = await _productsRepository.getProducts(
        limit: _itemsPerPage,
        skip: requestSkip,
      );

      final newProducts = response.products ?? [];
      final oldData = previousData;
      final allProducts = loadMore && oldData != null
          ? [...?oldData.products, ...newProducts]
          : newProducts;

      state = AsyncData(
        ProductsModel(
          products: allProducts,
          total: response.total,
          skip: response.skip,
          limit: response.limit,
        ),
      );
      _lastLoadedData = state.asData?.value;
      _skip = requestSkip + newProducts.length;
      _hasMore = newProducts.isNotEmpty && _skip < (response.total ?? _skip);
    } catch (error, stackTrace) {
      if (!loadMore || previousData == null) {
        state = AsyncError(error, stackTrace);
      } else {
        // Preserve already loaded products while exposing the pagination error.
        _lastLoadedData = previousData;
        state = AsyncData(previousData);
      }
    } finally {
      _isLoadingMore = false;
    }
  }
}

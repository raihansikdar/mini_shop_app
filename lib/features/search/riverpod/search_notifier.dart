import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/legacy.dart';
import 'package:mini_shop_app/features/search/model/search_model.dart';
import 'package:mini_shop_app/features/search/repository/search_repository.dart';

class SearchNotifier extends StateNotifier<AsyncValue<SearchModel>> {
  final SearchRepository _searchRepository;

  SearchNotifier(this._searchRepository) : super(const AsyncLoading());

  Future<void> searchProducts({required String text}) async {
    state = const AsyncLoading();
    try {
      final response = await _searchRepository.searchProducts(text: text);
      state = AsyncData(response);
    } catch (e, stackTrace) {
      state = AsyncError(e, stackTrace);
    }
  }
}

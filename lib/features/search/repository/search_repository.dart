import 'package:mini_shop_app/features/search/model/search_model.dart';

abstract class SearchRepository {
  Future<SearchModel> searchProducts({required String text});
}

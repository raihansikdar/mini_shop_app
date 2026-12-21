import 'package:mini_shop_app/features/category/model/category_model.dart';

abstract class CategoryRepository {
  Future<List<CategoryListModel>> getCategories();
}

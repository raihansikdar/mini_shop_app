import 'package:mini_shop_app/features/category/model/category_product_model.dart';

abstract class CategoryProductRepository {
  Future<CategoryProductModel> getCategoryProducts({required String slug});
}

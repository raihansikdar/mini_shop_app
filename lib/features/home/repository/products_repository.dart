import 'package:mini_shop_app/features/home/model/products_model.dart';

abstract class ProductsRepository {
 Future<List<Products>> getProducts();
}

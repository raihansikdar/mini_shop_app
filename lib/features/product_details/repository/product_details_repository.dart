import 'package:mini_shop_app/features/product_details/model/product_details_model.dart';

abstract class ProductDetailsRepository {
  Future<ProductDetailsModel>getProductDetails({required int id});
}

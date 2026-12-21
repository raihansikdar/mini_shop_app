import 'package:mini_shop_app/core/api_end_points/api_end_points.dart';
import 'package:mini_shop_app/core/constant/app_constant.dart';
import 'package:mini_shop_app/core/exception/app_exception.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/services/network_services/network_caller.dart';
import 'package:mini_shop_app/features/home/model/products_model.dart';

import 'products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  @override
  Future<List<Products>> getProducts()async {
    try{
      final response = await NetworkCaller.get(url: ApiEndPoint.productsUrl,enableLog: AppConstant.isEnable);
      if(response.isSuccess){
        final List<dynamic> productJson = response.body['products'];

        final List<Products> products = productJson
            .map<Products>((json) => Products.fromJson(json))
            .toList();

        return products;

      }else{
        throw AppException(response.errorMessage ?? "Failed to  fetch product data");
      }
    }catch(error,stackTrace){
      AppLogs.kLog('Error in product api : $error');
      AppLogs.kLog('StackTrace of product : $stackTrace');
      if (error is AppException) rethrow;
      throw AppException(error.toString());
    }
  }
}

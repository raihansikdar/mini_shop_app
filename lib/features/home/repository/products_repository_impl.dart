import 'package:mini_shop_app/core/api_end_points/api_end_points.dart';
import 'package:mini_shop_app/core/constant/app_constant.dart';
import 'package:mini_shop_app/core/exception/app_exception.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/services/network_services/network_caller.dart';
import 'package:mini_shop_app/features/home/model/products_model.dart';

import 'products_repository.dart';

class ProductsRepositoryImpl implements ProductsRepository {
  @override
  Future<ProductsModel> getProducts({required int limit, required int skip}) async {
    try{
      final separator = ApiEndPoint.productsUrl.contains('?') ? '&' : '?';
      final url = '${ApiEndPoint.productsUrl}${separator}limit=$limit&skip=$skip';
      final response = await NetworkCaller.get(url: url,enableLog: AppConstant.isEnable);
      if(response.isSuccess){
        return ProductsModel.fromJson(response.body);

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

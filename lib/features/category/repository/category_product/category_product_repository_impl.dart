import 'package:mini_shop_app/core/api_end_points/api_end_points.dart';
import 'package:mini_shop_app/core/constant/app_constant.dart';
import 'package:mini_shop_app/core/exception/app_exception.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/services/network_services/network_caller.dart';
import 'package:mini_shop_app/features/category/model/category_product_model.dart';

import 'category_product_repository.dart';

class CategoryProductRepositoryImpl implements CategoryProductRepository {
  @override
  Future<CategoryProductModel> getCategoryProducts({required String slug}) async {
    try {
      final response = await NetworkCaller.get(
        url: ApiEndPoint.categoryProductUrl(slug: slug),
        enableLog: AppConstant.isEnable,
      );
      if (response.isSuccess) {
        final categoryProductJson = response.body as Map<String, dynamic>;
        return CategoryProductModel.fromJson(categoryProductJson);
      } else {
        throw AppException(response.errorMessage ?? "Failed to fetch category products");
      }
    } catch (error, stackTrace) {
      AppLogs.kLog('Error in category product api : $error');
      AppLogs.kLog('StackTrace of category product : $stackTrace');
      if (error is AppException) rethrow;
      throw AppException(error.toString());
    }
  }
}

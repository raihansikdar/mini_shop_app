import 'package:mini_shop_app/core/api_end_points/api_end_points.dart';
import 'package:mini_shop_app/core/constant/app_constant.dart';
import 'package:mini_shop_app/core/exception/app_exception.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/services/network_services/network_caller.dart';
import 'package:mini_shop_app/features/category/model/category_model.dart';

import 'category_repository.dart';

class CategoryRepositoryImpl implements CategoryRepository {
  @override
  Future<List<CategoryListModel>> getCategories() async {
    try {
      final response = await NetworkCaller.get(
        url: ApiEndPoint.categoryUrl,
        enableLog: AppConstant.isEnable,
      );
      if (response.isSuccess) {
        final List<dynamic> categoryJson = response.body;
        return categoryJson
            .map<CategoryListModel>((json) => CategoryListModel.fromJson(json))
            .toList();
      } else {
        throw AppException(response.errorMessage ?? "Failed to fetch category data");
      }
    } catch (error, stackTrace) {
      AppLogs.kLog('Error in category api : $error');
      AppLogs.kLog('StackTrace of category : $stackTrace');
      if (error is AppException) rethrow;
      throw AppException(error.toString());
    }
  }
}

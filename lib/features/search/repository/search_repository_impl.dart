import 'package:mini_shop_app/core/api_end_points/api_end_points.dart';
import 'package:mini_shop_app/core/constant/app_constant.dart';
import 'package:mini_shop_app/core/exception/app_exception.dart';
import 'package:mini_shop_app/core/helper/app_logs/app_logs.dart';
import 'package:mini_shop_app/core/services/network_services/network_caller.dart';
import 'package:mini_shop_app/features/search/model/search_model.dart';

import 'search_repository.dart';

class SearchRepositoryImpl implements SearchRepository {
  @override
  Future<SearchModel> searchProducts({required String text}) async {
    try {
      final response = await NetworkCaller.get(
        url: ApiEndPoint.searchUrl,
        queryParameters: {'q': text},
        enableLog: AppConstant.isEnable,
      );

      if (response.isSuccess) {
        final searchJson = response.body as Map<String, dynamic>;
        return SearchModel.fromJson(searchJson);
      } else {
        throw AppException(response.errorMessage ?? "Failed to fetch search data");
      }
    } catch (error, stackTrace) {
      AppLogs.kLog('Error in product search api : $error');
      AppLogs.kLog('StackTrace of product search : $stackTrace');
      if (error is AppException) rethrow;
      throw AppException(error.toString());
    }
  }
}

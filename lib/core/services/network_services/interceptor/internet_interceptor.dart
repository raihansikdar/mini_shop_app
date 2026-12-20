import 'package:dio/dio.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';
import 'package:mini_shop_app/core/services/internet_service/internect_connectivity_checker.dart';

class InternetInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    try {
      await InternetConnectivityChecker.internetConnectivityCheck();
      handler.next(options); // continue request
    } on NoInternetException catch (e) {
      handler.reject(
        DioException(
          requestOptions: options,
          error: e,
          type: DioExceptionType.connectionError,
        ),
      );
    }
  }
}
import 'package:dio/dio.dart';
import 'package:mini_shop_app/core/services/network_services/interceptor/auth_interceptor.dart';
import 'package:mini_shop_app/core/services/network_services/interceptor/debug_interceptor.dart';
import 'package:mini_shop_app/core/services/network_services/interceptor/error_interceptor.dart';
import 'package:mini_shop_app/core/services/network_services/interceptor/internet_interceptor.dart';


class DioClient {
  static final Dio _dio = Dio(
    BaseOptions(
      baseUrl: '', // optional
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      validateStatus: (status) => true,
      headers: {
        'Content-Type': 'application/json',
      },
    ),
  )..interceptors.add(AuthInterceptor())
    ..interceptors.add(InternetInterceptor())
    ..interceptors.add(ErrorInterceptor())
    ..interceptors.add(DebugInterceptor());

  static Dio get dio => _dio;
}

import 'package:dio/dio.dart';
import 'package:mini_shop_app/core/services/auth_service/auth_token_storage.dart';

class AuthInterceptor extends Interceptor {
  @override
  void onRequest(
      RequestOptions options,
      RequestInterceptorHandler handler,
      ) async {
    // Read the latest saved token before every request.
    final token = await AuthTokenStorage.getAccessToken();

    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    handler.next(options);
  }
}

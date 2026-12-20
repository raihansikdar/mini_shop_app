import 'package:dio/dio.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';

class ErrorInterceptor extends Interceptor {
  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // No Internet
    if (err.error is NoInternetException) {
      // Forward the original exception instead of replacing it with a string.
      handler.next(err);
      return;
    }

    // Timeout
    if (err.type == DioExceptionType.connectionTimeout ||
        err.type == DioExceptionType.receiveTimeout) {
      handler.next(
        err.copyWith(error: 'Connection timeout'),
      );
      return;
    }

    // Server Errors
    if (err.response != null) {
      final statusCode = err.response!.statusCode;

      switch (statusCode) {
        case 400:
          err = err.copyWith(error: 'Bad Request');
          break;

        case 401:
          err = err.copyWith(error: 'Unauthorized');
          break;

        case 403:
          err = err.copyWith(error: 'Forbidden');
          break;

        case 404:
          err = err.copyWith(error: 'Not Found');
          break;

        case 422:
          err = err.copyWith(
            error: _extractMessage(err.response!.data) ??
                'Validation Error',
          );
          break;

        case 500:
        case 502:
        case 503:
          err = err.copyWith(error: 'Server Error');
          break;

        default:
          err = err.copyWith(error: 'Something went wrong');
      }
    }

    handler.next(err);
  }

  String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] ??
          data['error'] ??
          data['msg'];
    }
    return null;
  }
}

import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_clean_logger/pretty_dio_clean_logger.dart';

class DebugInterceptor extends Interceptor {
  final PrettyDioCleanLogger _logger = PrettyDioCleanLogger(
    requestHeader: true,
    requestBody: true,
    responseHeader: false,
    responseBody: true,
    error: true,
    compact: false,
    maxWidth: 120,
    enableLogOnRelease: true
  );

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    if (!kDebugMode) {
      handler.next(options);
      return;
    }

    final enableLog = options.extra['enableLog'] ?? true;

    if (enableLog) {
      _logger.onRequest(options, handler);
      return;
    }

    handler.next(options);
  }

  @override
  void onResponse(Response response, ResponseInterceptorHandler handler) {
    if (!kDebugMode) {
      handler.next(response);
      return;
    }
    final statusCode = response.statusCode ?? -1;
    final enableLog = response.requestOptions.extra['enableLog'] ?? true;


    //  ALWAYS log error responses (4xx / 5xx)
    if (statusCode >= 400) {
      _logger.onResponse(response, handler);
      return;
    }

    //  Log only successful responses when enableLog = true
    if (enableLog && (response.statusCode ?? 0) < 400) {
      _logger.onResponse(response, handler);
      return;
    }

    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    if (!kDebugMode) {
      handler.next(err);
      return;
    }

    // ALWAYS log errors (ignore enableLog)
    _logger.onError(err, handler);
    handler.next(err);
  }
}

// import 'dart:developer';
// import 'package:dio/dio.dart';
// import 'package:master_project/src/core/exception/no_internet_exception.dart';
// import 'package:master_project/src/internet_service/internect_connectivity_checker.dart';
//
// import 'dio_client.dart';
// import 'network_response.dart';
//
// class NetworkCaller {
//   static final Dio _dio = DioClient.dio;
//
//   /* ============================= GET ============================= */
//   static Future<NetworkResponse> get({required String url,
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     bool enableLog = true,
//   }) async {
//     try {
//       final response = await _dio.get(
//         url,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(extra: {'enableLog': enableLog}),
//       );
//       return _handleResponse(response);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     }
//   }
//
//   /* ============================= POST ============================= */
//   static Future<NetworkResponse> post({
//     required String url,
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     bool enableLog = true,
//     ProgressCallback? onSendProgress,
//   }) async {
//     try {
//       final response = await _dio.post(
//         url,
//         data: data,
//         queryParameters: queryParameters,
//         onSendProgress: onSendProgress,
//         options: Options(extra: {'enableLog': enableLog}),
//       );
//       return _handleResponse(response);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     }
//   }
//
//   /* ============================= PUT ============================= */
//   static Future<NetworkResponse> put({
//     required String url,
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     bool enableLog = true,
//   }) async {
//     try {
//       final response = await _dio.put(
//         url,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(extra: {'enableLog': enableLog}),
//       );
//       return _handleResponse(response);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     }
//   }
//
//   /* ============================= PATCH ============================= */
//   static Future<NetworkResponse> patch({
//     required String url,
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     bool enableLog = true,
//   }) async {
//     try {
//       final response = await _dio.patch(
//         url,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(extra: {'enableLog': enableLog}),
//       );
//       return _handleResponse(response);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     }
//   }
//
//   /* ============================= DELETE ============================= */
//   static Future<NetworkResponse> delete({
//     required String url,
//     dynamic data,
//     Map<String, dynamic>? queryParameters,
//     bool enableLog = true,
//   }) async {
//     try {
//       final response = await _dio.delete(
//         url,
//         data: data,
//         queryParameters: queryParameters,
//         options: Options(extra: {'enableLog': enableLog}),
//       );
//       return _handleResponse(response);
//     } on DioException catch (e) {
//       return _handleDioError(e);
//     }
//   }
//
//   /* ======================= RESPONSE HANDLER ======================= */
//   static NetworkResponse _handleResponse(Response response) {
//     final statusCode = response.statusCode ?? -1;
//
//     if (statusCode >= 200 && statusCode < 300) {
//       return NetworkResponse(
//         isSuccess: true,
//         statusCode: statusCode,
//         body: response.data,
//       );
//     }
//
//     if (statusCode == 401) {
//       _handleUnauthorized();
//     }
//
//     return NetworkResponse(
//       isSuccess: false,
//       statusCode: statusCode,
//       body: response.data,
//       errorMessage: 'Request failed',
//     );
//   }
//
//   /* ======================= ERROR HANDLER ======================= */
//   // static NetworkResponse _handleDioError(DioException e) {
//   //   if (e.type == DioExceptionType.connectionError) {
//   //     return NetworkResponse(
//   //       isSuccess: false,
//   //       statusCode: -1,
//   //       errorMessage: 'No Internet / CORS blocked',
//   //     );
//   //   }
//   //
//   //   if (e.type == DioExceptionType.connectionTimeout ||
//   //       e.type == DioExceptionType.receiveTimeout) {
//   //     return NetworkResponse(
//   //       isSuccess: false,
//   //       statusCode: -1,
//   //       errorMessage: 'Connection timeout',
//   //     );
//   //   }
//   //
//   //   if (e.response != null) {
//   //     return NetworkResponse(
//   //       isSuccess: false,
//   //       statusCode: e.response!.statusCode ?? -1,
//   //       body: e.response!.data,
//   //       errorMessage: 'Server error',
//   //     );
//   //   }
//   //
//   //   return NetworkResponse(
//   //     isSuccess: false,
//   //     statusCode: -1,
//   //     errorMessage: 'Unknown network error',
//   //   );
//   // }
//
//   static NetworkResponse _handleDioError(DioException e) {
//     if (e.error is NoInternetException) {
//       throw NoInternetException();
//     }
//
//     if (e.type == DioExceptionType.connectionError) {
//       return NetworkResponse(
//         isSuccess: false,
//         statusCode: -1,
//         errorMessage: 'No Internet Connection',
//       );
//     }
//
//     if (e.type == DioExceptionType.connectionTimeout ||
//         e.type == DioExceptionType.receiveTimeout) {
//       return NetworkResponse(
//         isSuccess: false,
//         statusCode: -1,
//         errorMessage: 'Connection timeout',
//       );
//     }
//
//     if (e.response != null) {
//       return NetworkResponse(
//         isSuccess: false,
//         statusCode: e.response!.statusCode ?? -1,
//         body: e.response!.data,
//         errorMessage: 'Server error',
//       );
//     }
//
//     return NetworkResponse(
//       isSuccess: false,
//       statusCode: -1,
//       errorMessage: 'Unknown network error',
//     );
//   }
//
//   static void _handleUnauthorized() {
//     log('401 Unauthorized');
//     // TODO: refresh token / logout
//   }
// }




import 'package:dio/dio.dart';
import 'package:mini_shop_app/core/exception/no_internet_exception.dart';
import 'package:mini_shop_app/core/services/auth_service/auth_session_manager.dart';
import 'package:mini_shop_app/core/services/network_services/dio_client.dart';
import 'network_response.dart';

class NetworkCaller {
  static final Dio _dio = DioClient.dio;

  static Future<NetworkResponse> get({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool enableLog = true,
  }) async {
    try {
      final response = await _dio.get(
        url,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'enableLog': enableLog}),
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  static Future<NetworkResponse> post({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool enableLog = true,
  }) async {
    try {
      final response = await _dio.post(
        url,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'enableLog': enableLog}),
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  static Future<NetworkResponse> put({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool enableLog = true,
  }) async {
    try {
      final response = await _dio.put(
        url,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'enableLog': enableLog}),
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  static Future<NetworkResponse> delete({
    required String url,
    dynamic data,
    Map<String, dynamic>? queryParameters,
    bool enableLog = true,
  }) async {
    try {
      final response = await _dio.delete(
        url,
        data: data,
        queryParameters: queryParameters,
        options: Options(extra: {'enableLog': enableLog}),
      );

      return _handleResponse(response);
    } on DioException catch (e) {
      return _handleError(e);
    }
  }

  /* ================= RESPONSE ================= */

  static NetworkResponse _handleResponse(Response response) {
    final statusCode = response.statusCode ?? -1;

    if (statusCode >= 200 && statusCode < 300) {
      return NetworkResponse(
        isSuccess: true,
        statusCode: statusCode,
        body: response.data,
      );
    }

    if (statusCode == 401) {
      // Clear the local session and redirect when the API says the user is unauthorized.
      AuthSessionManager.logoutAndRedirectToLogin();
    }

    return NetworkResponse(
      isSuccess: false,
      statusCode: statusCode,
      body: response.data,
      errorMessage: _extractMessage(response.data) ?? 'Request failed',
    );
  }

  /* ================= ERROR ================= */

  static NetworkResponse _handleError(DioException e) {
    // Keep the offline exception type intact so the UI can show OfflineScreen.
    if (e.error is NoInternetException) {
      throw e.error as NoInternetException;
    }

    return NetworkResponse(
      isSuccess: false,
      statusCode: e.response?.statusCode ?? -1,
      body: e.response?.data,
      errorMessage: e.error?.toString() ?? 'Something went wrong',
    );
  }

  static String? _extractMessage(dynamic data) {
    if (data is Map<String, dynamic>) {
      return data['message'] ??
          data['error'] ??
          data['msg'];
    }
    return null;
  }
}

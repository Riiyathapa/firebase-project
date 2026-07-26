import 'package:bloc_implementation/core/response/api_response.dart';
import 'package:bloc_implementation/utils/local_storage.dart';
import 'package:bloc_implementation/utils/status_util.dart';
import 'package:dio/dio.dart';
import 'package:firebase_implementation/utils/local_storage.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:internet_connection_checker_plus/internet_connection_checker_plus.dart';

class DioHttp {
  final Dio dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {"Content-Type": "application/json"},
    ),
  );

  // DioHttp() {
  //   dio.interceptors.add(
  //     InterceptorsWrapper(
  //       // Runs BEFORE every request — checks  expiry
  //       onRequest: (options, handler) async {
  //         String  = await LocalStorage.getStringValue(
  //             LocalStorage.Str);

  //         if (.isNotEmpty && JwtDecoder.isExpired()) {
  //           await _handleSessionExpired();
  //           return; // stop the request
  //         }

  //         return handler.next(options);
  //       },

  //       // Runs when response comes — catches 401 as backup
  //       onError: (DioException error, handler) async {
  //         if (error.response?.statusCode == 401) {
  //           await _handleSessionExpired();
  //         }
  //         return handler.next(error);
  //       },
  //     ),
  //   );
  // }

  // Clear storage and navigate to login
  Future<void> _handleSessionExpired() async {
    await LocalStorage.saveStringValue(LocalStorage.tokenStr, "");
    await LocalStorage.saveIntValue(LocalStorage.idStr, 0);
    await LocalStorage.saveBooleanValue(LocalStorage.isLoginStr, false);

    //   NavigatorKey.key.currentState?.pushNamedAndRemoveUntil(
    //     Routes.loginRoutes,
    //     (route) => false,
    //   );
  }

  /// POST
  Future<ApiResponse<dynamic>> post({required String url, dynamic data}) async {
    try {
      final networkError = await checkInternetConnection();
      if (networkError != null) {
        return networkError;
      }
      Response response = await dio.post(
        url,
        data: data,
        options: await _options(),
      );
      return _successResponse(response);
    } on DioException catch (e) {
      return _errorResponse(e);
    }
  }

  /// GET
  Future<ApiResponse<dynamic>> get({required String url}) async {
    try {
      final networkError = await checkInternetConnection();
      if (networkError != null) {
        return networkError;
      }
      Response response = await dio.get(url, options: await _options());
      return _successResponse(response);
    } on DioException catch (e) {
      return _errorResponse(e);
    }
  }

  /// PUT
  Future<ApiResponse<dynamic>> put({required String url, dynamic data}) async {
    try {
      final networkError = await checkInternetConnection();
      if (networkError != null) {
        return networkError;
      }
      Response response = await dio.put(
        url,
        data: data,
        options: await _options(),
      );
      return _successResponse(response);
    } on DioException catch (e) {
      return _errorResponse(e);
    }
  }

  /// DELETE
  Future<ApiResponse<dynamic>> delete({
    required String url,
    dynamic data,
  }) async {
    try {
      final networkError = await checkInternetConnection();
      if (networkError != null) {
        return networkError;
      }
      Response response = await dio.delete(
        url,
        data: data,
        options: await _options(),
      );
      return _successResponse(response);
    } on DioException catch (e) {
      return _errorResponse(e);
    }
  }

  ApiResponse<dynamic> _successResponse(Response response) {
    return ApiResponse(
      type: StatusUtil.success,
      success: true,
      message: response.data["message"] ?? "",
      data: response.data["data"],
    );
  }

  ApiResponse<dynamic> _errorResponse(DioException e) {
    // if (e.error is SocketException ||
    //     e.type == DioExceptionType.connectionError ||
    //     e.type == DioExceptionType.connectionTimeout) {
    //   return ApiResponse(
    //     success: false,
    //     type: StatusUtil.noInternet,
    //     message: "No Internet",
    //   );
    // }
    return ApiResponse(
      type: StatusUtil.failure,
      success: false,
      message: e.response?.data is Map
          ? e.response?.data["message"] ?? "Something went wrong"
          : "Something went wrong",
    );
  }

  Future<Options> _options() async {
    final String? token = await LocalStorage.getStringValue(
      LocalStorage.tokenStr,
    );
    return Options(
      headers: {
        if (token != null && token.isNotEmpty) "Authorization": "Bearer $token",
      },
    );
  }

  Future<ApiResponse<dynamic>?> checkInternetConnection() async {
    final checker = InternetConnection();

    final result = await checker.hasInternetAccess;
    if (!result) {
      return ApiResponse(
        success: false,
        message: "No Internet Connection",
        type: StatusUtil.noInternet,
      );
    }
    return null;
  }
}

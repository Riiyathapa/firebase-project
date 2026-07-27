
import 'package:firebase_implementation/core/network/dio_http.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login-response_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login_request_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/utils/api_const.dart';
import 'package:firebase_implementation/utils/local_storage.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class LoginServiceImpl implements LoginService {
  final DioHttp dioHttp; 
  LoginServiceImpl(this.dioHttp);

  @override
  Future<ApiResponse<LoginResponseModel>> login(
    LoginRequestModel request,
  ) async {
    ApiResponse response = await dioHttp.post(
      url: Api.login,
      data: request.toJson(),
    );

    if (response.type != StatusUtil.success) {
      return ApiResponse(
        success: response.success,
        message: response.message,
        type: response.type,
      );
    }
    final loginResponse = LoginResponseModel.fromJson({
      "status": 200,
      "message": response.message,
      "data": response.data,
    });
    final token = loginResponse.data?.token;
    final id =
        loginResponse.data?.userId ??
        loginResponse.data?.studentId ??
        loginResponse.data?.teacherId;

    await LocalStorage.saveStringValue(LocalStorage.tokenStr, token ?? "");
    await LocalStorage.saveIntValue(LocalStorage.idStr, id ?? 0);
    await LocalStorage.saveBooleanValue(LocalStorage.isLoginStr, true);

    return ApiResponse(
      success: response.success,
      message: response.message,
      type: response.type,
      data: loginResponse,
    );
  }
}

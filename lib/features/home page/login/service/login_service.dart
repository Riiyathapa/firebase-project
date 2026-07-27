import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login-response_model.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login_request_model.dart';

abstract class LoginService {
  Future<ApiResponse<LoginResponseModel>> login(LoginRequestModel request);
}

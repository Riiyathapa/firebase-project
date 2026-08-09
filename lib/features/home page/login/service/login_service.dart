import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login_model.dart';

abstract class LoginService {
  Future<ApiResponse<void>> login(Loginmodel request);
}
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/signup_model.dart';
 
 abstract class SignupService {
  Future<ApiResponse> signup(Signupmodel request);
}


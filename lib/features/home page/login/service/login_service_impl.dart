import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_implementation/core/network/network_service.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class LoginServiceImpl implements LoginService {
  @override
  Future<ApiResponse<void>> login(Loginmodel request) async {
    try {
       final isConnected = await NetworkService.isConnected();
      if (!isConnected) {
        return ApiResponse(
          message: "No Internet Connection",
          type: StatusUtil.noInternet,
        );
      }

      final querySnapshot = await FirebaseFirestore.instance
          .collection("Signup")
          .where("email", isEqualTo: request.emailaddress)
          .where("password", isEqualTo: request.password)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return ApiResponse<void>(
          message: "Login Successful",
          type: StatusUtil.success,
        );
      }

      return ApiResponse<void>(
        message: "Invalid email address or password",
        type: StatusUtil.failure,
      );
    } catch (e) {
      return ApiResponse<void>(
        message: e.toString(),
        type: StatusUtil.failure,
      );
    }
  }
}
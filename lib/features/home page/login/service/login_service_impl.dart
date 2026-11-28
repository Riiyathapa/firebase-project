import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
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
        return ApiResponse<void>(
          message: "No Internet Connection",
          type: StatusUtil.noInternet,
        );
      }

      final auth = FirebaseAuth.instance;

      try {
        await auth.signInWithEmailAndPassword(
          email: request.emailaddress.trim(),
          password: request.password,
        );

        return ApiResponse<void>(
          message: "Login Successful",
          type: StatusUtil.success,
        );
      } on FirebaseAuthException catch (e) {
        if (e.code == 'user-not-found') {
          return await _migrateOldUser(request);
        }

        return ApiResponse<void>(
          message: e.code == 'wrong-password' ||
                  e.code == 'invalid-credential'
              ? "Invalid email address or password"
              : e.message ?? "Login failed",
          type: StatusUtil.failure,
        );
      }
    } catch (e) {
      return ApiResponse<void>(
        message: e.toString(),
        type: StatusUtil.failure,
      );
    }
  }

  Future<ApiResponse<void>> _migrateOldUser(Loginmodel request) async {
    try {
      final querySnapshot = await FirebaseFirestore.instance
          .collection("Signup")
          .where("email", isEqualTo: request.emailaddress.trim())
          .where("password", isEqualTo: request.password)
          .get();

      if (querySnapshot.docs.isEmpty) {
        return ApiResponse<void>(
          message: "Invalid email address or password",
          type: StatusUtil.failure,
        );
      }

      await FirebaseAuth.instance.createUserWithEmailAndPassword(
        email: request.emailaddress.trim(),
        password: request.password,
      );

      await querySnapshot.docs.first.reference.update({
        "password": FieldValue.delete(),
      });

      return ApiResponse<void>(
        message: "Login Successful",
        type: StatusUtil.success,
      );
    } on FirebaseAuthException catch (e) {
      return ApiResponse<void>(
        message: e.message ?? "Account migration failed",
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
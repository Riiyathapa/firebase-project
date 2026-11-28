import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/signup_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class SignupServiceImpl implements SignupService {
  @override
  Future<ApiResponse<void>> signup(Signupmodel request) async {
    try {
      // Check email and password
      if (request.email == null ||
          request.password == null ||
          request.email!.trim().isEmpty ||
          request.password!.isEmpty) {
        return ApiResponse(
          message: "Please enter email and password",
          type: StatusUtil.failure,
        );
      }

      final email = request.email!.trim().toLowerCase();

      // Check whether email already exists in Firestore
      final querySnapshot = await FirebaseFirestore.instance
          .collection("Signup")
          .where("email", isEqualTo: email)
          .get();

      if (querySnapshot.docs.isNotEmpty) {
        return ApiResponse(
          message: "Email already exists",
          type: StatusUtil.failure,
        );
      }

      // Create Firebase Authentication account
      final userCredential = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: email,
            password: request.password!,
          );

      // Assign role based on email
      final String role = email == 'riyu34@gmail.com' ? 'admin' : 'user';

      // Save user information in Firestore
      await FirebaseFirestore.instance.collection("Signup").add({
        'username': request.username,
        'email': email,
        'uid': userCredential.user!.uid,
        'role': role,
      });

      return ApiResponse(
        message: "Data Successfully Saved",
        type: StatusUtil.success,
      );
    } on FirebaseAuthException catch (e) {
      return ApiResponse(
        message: e.message ?? "Signup failed",
        type: StatusUtil.failure,
      );
    } catch (e) {
      return ApiResponse(message: e.toString(), type: StatusUtil.failure);
    }
  }
}

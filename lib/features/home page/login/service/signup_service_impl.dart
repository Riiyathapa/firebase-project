import 'dart:ffi';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_implementation/core/response/api_response.dart';
import 'package:firebase_implementation/features/home%20page/login/model/signup_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class SignupServiceImpl implements SignupService {
  @override
  @override
Future<ApiResponse<Void>> signup(Signupmodel request) async {
  try {
    // Check if the email already exists
    final querySnapshot = await FirebaseFirestore.instance
        .collection("Signup")
        .where("email", isEqualTo: request.email)
        .get();

    if (querySnapshot.docs.isNotEmpty) {
      return ApiResponse(
        message: "Email already exists",
        type: StatusUtil.failure,
      );
    }

    // Save the new user
    await FirebaseFirestore.instance
        .collection("Signup")
        .add(request.toJson());

    return ApiResponse(
      message: "Data Successfully Saved",
      type: StatusUtil.success,
    );
  } catch (e) {
    return ApiResponse(
      message: e.toString(),
      type: StatusUtil.failure,
    );
  }
}
}

import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/signup_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class SignupState extends Equatable{
  
  final StatusUtil status;
  final Signupmodel? signupResponse;
  final String? message;

 const SignupState({
    this.status=StatusUtil.initial,
    this.signupResponse,
    this.message
  });
  
  SignupState copyWith({
    StatusUtil? status,
    Signupmodel? signupResponse,
    String? message,
  }){
    return SignupState(
      status: status?? this.status,
      signupResponse: signupResponse?? this.signupResponse,
      message: message,
    );
  }
  
 
  @override
  
  List<Object?> get props => [
    status,
    signupResponse,
    message,
  ];
}

    
import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login-response_model.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class LoginState extends Equatable {
  final StatusUtil status;
  final LoginResponseModel? loginResponse;
  final String? errorMessage;
  final bool showPassword;

  const LoginState({
    this.status = StatusUtil.initial,
    this.loginResponse,
    this.errorMessage,
    this.showPassword = false,
  });

  LoginState copyWith({
    StatusUtil? status,
    LoginResponseModel? loginResponse,
    String? errorMessage,
    bool? showPassword,
  }) {
    return LoginState(
      status: status ?? this.status,
      loginResponse: loginResponse ?? this.loginResponse,
      errorMessage: errorMessage,
      showPassword: showPassword ?? this.showPassword,
    );
  }

  @override
  List<Object?> get props => [
    status,
    loginResponse,
    errorMessage,
    showPassword,
  ];
}

import 'package:equatable/equatable.dart';
import 'package:firebase_implementation/utils/status_util.dart';

class LoginState extends Equatable {
  final StatusUtil status;
  final String? message;

  const LoginState({
    this.status = StatusUtil.initial,
    this.message,
  });

  LoginState copyWith({
    StatusUtil? status,
    String? message,
  }) {
    return LoginState(
      status: status ?? this.status,
      message: message,
    );
  }

  @override
  List<Object?> get props => [
        status,
        message,
      ];
}
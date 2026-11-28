import 'package:equatable/equatable.dart';

abstract class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

class LoginButtonEvent extends LoginEvent {
  final String emailAddress;
  final String password;

  const LoginButtonEvent({
    required this.emailAddress,
    required this.password,
  });

  @override
  List<Object?> get props => [emailAddress, password];
}
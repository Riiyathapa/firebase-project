import 'package:equatable/equatable.dart';

class LoginEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class LoginButtonEvent extends LoginEvent {
  final String emailAddress;
  final String password;

  LoginButtonEvent({
    required this.emailAddress,
    required this.password,
  });

  @override
  List<Object?> get props => [
        emailAddress,
        password,
      ];
}
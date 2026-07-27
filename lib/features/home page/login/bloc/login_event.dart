import 'package:equatable/equatable.dart';


class LoginEvent extends Equatable {
  
  @override
  List<Object?> get props => [];
}

class LoginButtonEvent extends LoginEvent {
  final String username;
  final String password;

  LoginButtonEvent({required this.username, required this.password});

  @override
  List<Object?> get props => [username, password];
}

class PasswordvisibilityEvent extends LoginEvent {
  PasswordvisibilityEvent();
}



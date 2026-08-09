import 'package:equatable/equatable.dart';

class SignupEvent extends Equatable{

  @override
  List<Object?> get props => [];
}
class SignupButtonEvent extends SignupEvent{
  final String username;
  final String password;
  final String emailAddress;
  final String confirmPassword;

  SignupButtonEvent({
    required this.username,
    required this.password,
    required this.confirmPassword,
    required this.emailAddress,
  });

  @override
  List<Object?> get props => [username, emailAddress,password,confirmPassword];
}


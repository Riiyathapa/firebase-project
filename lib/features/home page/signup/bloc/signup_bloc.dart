import 'package:firebase_implementation/features/home%20page/login/model/signup_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_event.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_state.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  final SignupService signupService;

  SignupBloc(this.signupService) : super(SignupState()) {
    on<SignupButtonEvent>((event, emit) async {
      emit(
        state.copyWith(
          status: StatusUtil.loading,
          message: null));
     
      final response = await signupService.signup(
        Signupmodel(
          username: event.username.trim(),
          password: event.password.trim(),
          email: event.emailAddress.trim(),
          confirmPassword: event.confirmPassword.trim(),
        ),
      );

      emit(
        state.copyWith(
          status: response.type, 
          message: response.message));
    });
  }
}
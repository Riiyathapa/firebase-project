import 'package:firebase_implementation/features/home%20page/login/bloc/login_event.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_state.dart';
import 'package:firebase_implementation/features/home%20page/login/model/login_request_model.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/utils/status_util.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  final LoginService loginService;
  LoginBloc(this.loginService) : super(LoginState()) {
    on<LoginButtonEvent>((event, emit) async {
      emit(state.copyWith(status: StatusUtil.loading, errorMessage: null));

      on<PasswordvisibilityEvent>((event, emit) {
        emit(state.copyWith(showPassword: !state.showPassword));
      });

      try {
        final response = await loginService.login(
          LoginRequestModel(
            username: event.username.trim(),
            password: event.password.trim(),
          ),
        );

        emit(
          state.copyWith(
            status: response.type,
            loginResponse: response.data,
            errorMessage: response.message,
          ),
        );
      } catch (e) {
        emit(
          state.copyWith(
            status: StatusUtil.failure,
            errorMessage: e.toString(),
          ),
        );
      }
    });
  }
}

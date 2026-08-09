import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_bloc.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Service
  getIt.registerLazySingleton<SignupService>(
    () => SignupServiceImpl(),
  );
  getIt.registerLazySingleton<LoginService>(
    () => LoginServiceImpl(),
  );

  // Bloc
  getIt.registerFactory<SignupBloc>(
    () => SignupBloc(getIt()),
  );
   getIt.registerFactory<LoginBloc>(
    () => LoginBloc(getIt()),
  );
  
}
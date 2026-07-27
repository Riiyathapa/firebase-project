
import 'package:firebase_implementation/core/network/dio_http.dart';
import 'package:firebase_implementation/features/home%20page/logbook/bloc/logbook_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/service/logbook_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/logbook_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service_impl.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  //Core
  getIt.registerLazySingleton<DioHttp>(() => DioHttp());

  //Services
  getIt.registerLazySingleton<LoginService>(() => LoginServiceImpl(getIt()));
  getIt.registerLazySingleton<LogbookService>(
    () => LogbookServiceImpl(getIt()),
  );


  //bloc
  getIt.registerFactory<LoginBloc>(() => LoginBloc(getIt()));
  getIt.registerFactory<LogbookBloc>(() => LogbookBloc(getIt()));

}

import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_bloc.dart';
import 'package:firebase_implementation/utils/cloudinary_service.dart';
import 'package:get_it/get_it.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  // Service
  getIt.registerLazySingleton<SignupService>(() => SignupServiceImpl());
  getIt.registerLazySingleton<LoginService>(() => LoginServiceImpl());
  getIt.registerLazySingleton<AddProductService>(() => AddProductServiceImpl());
    getIt.registerLazySingleton<CloudinaryService>(() => CloudinaryService());
  

  // Bloc
  getIt.registerFactory<SignupBloc>(() => SignupBloc(getIt()));
  getIt.registerFactory<LoginBloc>(() => LoginBloc(getIt()));
  getIt.registerFactory<AddProductBloc>(() => AddProductBloc(getIt(),getIt()));
}

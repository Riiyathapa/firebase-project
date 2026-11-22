import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_products_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service.dart';
import 'package:firebase_implementation/features/home%20page/add_products/service/add_products_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_bloc.dart';
import 'package:firebase_implementation/features/home%20page/cart/service/cart_service.dart';
import 'package:firebase_implementation/features/home%20page/cart/service/cart_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/login_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service.dart';
import 'package:firebase_implementation/features/home%20page/login/service/signup_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_bloc.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/service/payment_service.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/service/payment_service_impl.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_bloc.dart';
import 'package:firebase_implementation/features/search/bloc/search_bloc.dart';
import 'package:firebase_implementation/utils/cloudinary_service.dart';
import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

Future<void> setupLocator() async {
  //core
  final sharedPreferences = await SharedPreferences.getInstance();
  getIt.registerLazySingleton<SharedPreferences>(() => sharedPreferences);

  // Service
  getIt.registerLazySingleton<SignupService>(() => SignupServiceImpl());
  getIt.registerLazySingleton<LoginService>(() => LoginServiceImpl());
  getIt.registerLazySingleton<AddProductService>(() => AddProductServiceImpl());
  getIt.registerLazySingleton<CloudinaryService>(() => CloudinaryService());
  getIt.registerLazySingleton<CartService>(() => CartServiceImpl());
  getIt.registerLazySingleton<PaymentService>(() => PaymentServiceImpl());

  // Bloc
  getIt.registerFactory<SignupBloc>(() => SignupBloc(getIt()));
  getIt.registerFactory<LoginBloc>(() => LoginBloc(getIt()));
  getIt.registerFactory<AddProductBloc>(() => AddProductBloc(getIt(), getIt()));
  getIt.registerFactory<GetProductBloc>(() => GetProductBloc(getIt()));
  getIt.registerFactory<SearchBloc>(() => SearchBloc(getIt()));
  getIt.registerFactory<CartBloc>(() => CartBloc(getIt()));
  getIt.registerFactory<PaymentBloc>(() => PaymentBloc(getIt()));
}

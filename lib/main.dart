import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/presentation/home_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/login_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/signup_page.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_bloc.dart';
import 'package:firebase_implementation/firebase_options.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/utils/injection_container.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await setupLocator();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SignupBloc>(create: (context) => getIt<SignupBloc>()),
        BlocProvider<LoginBloc>(create: (context) => getIt<LoginBloc>()),
        BlocProvider<AddProductBloc>(
          create: (context) => getIt<AddProductBloc>(),
        ),
      ],
      child: MaterialApp(
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: LoginPage(),
        onGenerateRoute: RouteGenerator.generateRoute,
      ),
    );
  }
}

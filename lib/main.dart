import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/add_product_bloc.dart';
import 'package:firebase_implementation/features/home%20page/add_products/bloc/get_products_bloc.dart';
import 'package:firebase_implementation/features/home%20page/cart/bloc/cart_bloc.dart';
import 'package:firebase_implementation/features/home%20page/login/bloc/login_bloc.dart';
import 'package:firebase_implementation/features/home%20page/payment_method/bloc/payment_bloc.dart';
import 'package:firebase_implementation/features/home%20page/presentation/login_page.dart';
import 'package:firebase_implementation/features/home%20page/presentation/signup_page.dart';
import 'package:firebase_implementation/features/home%20page/signup/bloc/signup_bloc.dart';
import 'package:firebase_implementation/features/search/bloc/search_bloc.dart';
import 'package:firebase_implementation/firebase_options.dart';
import 'package:firebase_implementation/routes/routes.dart';
import 'package:firebase_implementation/routes/routes_generator.dart';
import 'package:firebase_implementation/utils/injection_container.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  await setupLocator();

  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  FirebaseMessaging messaging = FirebaseMessaging.instance;
  final GlobalKey<NavigatorState> firebaseNavigatorKey =
      GlobalKey<NavigatorState>();
  final GlobalKey<ScaffoldMessengerState> scaffoldKey =
      GlobalKey<ScaffoldMessengerState>();
  final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
      FlutterLocalNotificationsPlugin();

  Future<void> createNotificationChannel() async {
    const AndroidNotificationChannel channel = AndroidNotificationChannel(
      'high_importance_channel',
      'High Importance Notifications',
      description: 'Used for important notifications',
      importance: Importance.max,
    );

    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >()
        ?.createNotificationChannel(channel);
  }

  Future<void> showNotification(String title, String body) async {
    const AndroidNotificationDetails androidNotificationDetails =
        AndroidNotificationDetails(
          'high_importance_channel',
          'High Importance Notifications',
          channelDescription: 'Important notifications',
          importance: Importance.max,
          priority: Priority.high,
        );

    const NotificationDetails notificationDetails = NotificationDetails(
      android: androidNotificationDetails,
    );

    await flutterLocalNotificationsPlugin.show(
      id: DateTime.now().millisecondsSinceEpoch ~/ 1000,
      title: title,
      body: body,
      notificationDetails: notificationDetails,
    );
  }

  void configureFirebaseMessaging() {
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      showNotification(
        message.notification?.title ?? 'New Notification',
        message.notification?.body ?? '',
      );
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      firebaseNavigatorKey.currentState?.pushNamed(Routes.notificationRoutes);
    });
  }

  Future<void> initNotifications() async {
    // Initialize native Android and iOS notifications
    const AndroidInitializationSettings initializationSettingsAndroid =
        AndroidInitializationSettings('@mipmap/ic_launcher');

    const DarwinInitializationSettings initializationSettingsIOS =
        DarwinInitializationSettings(
          requestAlertPermission: true,
          requestBadgePermission: true,
          requestSoundPermission: true,
        );

    const InitializationSettings initializationSettings =
        InitializationSettings(
          android: initializationSettingsAndroid,
          iOS: initializationSettingsIOS,
        );

    await flutterLocalNotificationsPlugin.initialize(
      settings: initializationSettings,
      onDidReceiveNotificationResponse: (details) {
        firebaseNavigatorKey.currentState?.pushNamed(Routes.notificationRoutes);
      },
    );
  }

  Future<void> notificationsPermission() async {
    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );

    print('FCM Permission: ${settings.authorizationStatus}');

    final androidImplementation = flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();

    await androidImplementation?.requestNotificationsPermission();

    final token = await messaging.getToken();
    print("FCM Token: $token");
  }

  @override
  void initState() {
    super.initState();
    initializeFirebaseNotifications();
  }

  Future<void> initializeFirebaseNotifications() async {
    await initNotifications();
    await createNotificationChannel();
    await notificationsPermission();
    configureFirebaseMessaging();
  }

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
        BlocProvider<GetProductBloc>(
          create: (context) => getIt<GetProductBloc>(),
        ),
        BlocProvider<SearchBloc>(create: (context) => getIt<SearchBloc>()),
        BlocProvider<CartBloc>(create: (context) => getIt<CartBloc>()),
        BlocProvider<PaymentBloc>(create: (context) => getIt<PaymentBloc>()),
      ],
      child: MaterialApp(
        navigatorKey: firebaseNavigatorKey,
        scaffoldMessengerKey: scaffoldKey,
        onGenerateRoute: RouteGenerator.generateRoute,
        title: 'Flutter Demo',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
        home: LoginPage(),
      ),
    );
  }
}

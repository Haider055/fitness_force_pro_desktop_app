import 'dart:io';

import 'package:fitness_force_desktop_app/Others/AppTheme.dart';
import 'package:fitness_force_desktop_app/models/Admin.dart';
import 'package:fitness_force_desktop_app/models/MonthlyFee.dart';
import 'package:fitness_force_desktop_app/models/NotificationCount.dart';
import 'package:fitness_force_desktop_app/models/Settings.dart';
import 'package:fitness_force_desktop_app/models/Subscriber.dart';
import 'package:flutter/material.dart';
import 'package:fitness_force_desktop_app/views/screens/SplashScreen.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/adapters.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  HttpOverrides.global = MyHttpOverrides();
  ErrorWidget.builder = (FlutterErrorDetails details) {
    return Center(
      child: Text(
        "Error: ${details.exceptionAsString()}",
        textDirection: TextDirection.ltr,
      ),
    );
  };
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(SubscriberAdapter());
  Hive.registerAdapter(AdminAdapter());
  Hive.registerAdapter(MonthlyFeeAdapter());
  Hive.registerAdapter(NotificationCountAdapter());
  Hive.registerAdapter(SettingsAdapter());

  await Hive.openBox<Subscriber>('subscribers');
  await Hive.openBox<Admin>('admins');
  await Hive.openBox<MonthlyFee>('monthly_fee');
  await Hive.openBox<NotificationCount>('notifications_count');
  await Hive.openBox<Settings>('settings');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Fitness Force',
      theme: AppTheme.themeData,
      home: const SplashScreen(),
    );
  }
}

class MyHttpOverrides extends HttpOverrides {
  @override
  HttpClient createHttpClient(SecurityContext? context) {
    return super.createHttpClient(context)
      ..badCertificateCallback =
          (X509Certificate cert, String host, int port) => true;
  }
}

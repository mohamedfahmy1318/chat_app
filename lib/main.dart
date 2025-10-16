import 'package:chat_app/config/theme/app_theme.dart';
import 'package:chat_app/core/routing/app_router.dart';
import 'package:chat_app/core/services/service_locator.dart';
import 'package:chat_app/presentation/screens/splash/splash_screen.dart';
import 'package:flutter/material.dart';

void main() async {
  await setupServiceLocator();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      navigatorKey: getIt<AppRouter>().navigatorKey,
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}

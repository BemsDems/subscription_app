import 'package:flutter/material.dart';
import 'controller/subscription_controller.dart';
import 'core/theme.dart';
import 'screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(MyApp(controller: SubscriptionController()));
}

class MyApp extends StatelessWidget {
  final SubscriptionController controller;

  const MyApp({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Premium App',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      home: SplashScreen(controller: controller),
    );
  }
}

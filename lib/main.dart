import 'package:flutter/material.dart';
import 'package:learningsys/theme/app_theme.dart';
import 'package:learningsys/screens/splash_screen.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Learning Management System',
      debugShowCheckedModeBanner: false, // Optional: remove debug banner for cleaner look
      theme: AppTheme.lightTheme,
      home: const SplashScreen(),
    );
  }
}

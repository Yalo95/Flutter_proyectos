import 'package:calculadora/routes/app_routes.dart';
import 'package:calculadora/screens/calculator_screen.dart';
import 'package:calculadora/screens/home_screen.dart';
import 'package:calculadora/theme/theme.dart';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

   @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.initialRoute,
      routes: AppRoutes.getAppRoutes(),
      theme: AppTheme.gondorTheme,
    );
  }
}

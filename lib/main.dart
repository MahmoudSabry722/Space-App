import 'package:flutter/material.dart';
import 'package:space/core/theme/app_theme.dart';
import 'package:space/screens/home_screen.dart';
import 'package:space/screens/login_screen.dart';
import 'package:space/screens/planet_details.dart';
import 'core/app_route.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Space',
      theme: AppTheme.appTheme,
      debugShowCheckedModeBanner: false,
      routes: {
          AppRoute.login: (context)=>LoginScreen(),
          AppRoute.home: (context)=>HomeScreen(),
          AppRoute.details: (context)=>PlanetDetails(),
      },
      initialRoute: AppRoute.login,
    );
  }
}
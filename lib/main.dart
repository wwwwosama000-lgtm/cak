import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';

void main() {
  runApp( YemenInsuranceApp());
}

class YemenInsuranceApp extends StatelessWidget {
  const YemenInsuranceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'التأمين اليمني',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Cairo',
        scaffoldBackgroundColor:  Color(0xFFF5F5F5),
        appBarTheme:  AppBarTheme(
          backgroundColor: Color(0xFF0D47A1),
          elevation: 0,
          centerTitle: true,
          iconTheme: IconThemeData(color: Colors.white),
        ),
      ),
      home:  SplashScreen(),
    );
  }
}
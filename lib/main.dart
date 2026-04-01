import 'package:flutter/material.dart';
import 'package:gymapp/views/splash/sp.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Gym App',
      theme: ThemeData(
        scaffoldBackgroundColor: Color(0xFFF1F5F9),
        appBarTheme: AppBarTheme(backgroundColor: Color(0xFFF1F5F9)),
      ),
      home: GymSplash(),
    );
  }
}

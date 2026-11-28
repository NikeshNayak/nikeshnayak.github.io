import 'package:flutter/material.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final Map<int, Color> colorList = {
    50: const Color.fromRGBO(6, 23, 50, 0.1),
    100: const Color.fromRGBO(6, 23, 50, 0.2),
    200: const Color.fromRGBO(6, 23, 50, 0.3),
    300: const Color.fromRGBO(6, 23, 50, 0.4),
    400: const Color.fromRGBO(6, 23, 50, 0.5),
    500: const Color.fromRGBO(6, 23, 50, 0.6),
    600: const Color.fromRGBO(6, 23, 50, 0.7),
    700: const Color.fromRGBO(6, 23, 50, 0.8),
    800: const Color.fromRGBO(6, 23, 50, 0.9),
    900: const Color.fromRGBO(6, 23, 50, 1.0),
  };

  MyApp({super.key});

  // This widget is the root of your application.

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Nikesh Nayak',
      theme: ThemeData(
        primarySwatch: MaterialColor(0xFF061732, colorList),
        fontFamily: 'Poppins',
        inputDecorationTheme: kDefaultInputDecorationTheme,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: HomeScreen(),
    );
  }
}

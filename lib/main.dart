import 'package:flutter/material.dart';
import 'package:journey/screens/home_screen.dart';

void main() {
  runApp(JourneyApp());
}

class JourneyApp extends StatelessWidget {
  const JourneyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 2, 78, 210),
          primary: const Color.fromARGB(255, 2, 78, 210),
        ),
      ),
      home: HomeScreen(),
    );
  }
}

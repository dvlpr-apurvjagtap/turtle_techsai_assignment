import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/navigation/bottom_navbar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      theme: ThemeData.light(),
      themeMode: ThemeMode.light,
      home: BottomNavbar(),
    );
  }
}

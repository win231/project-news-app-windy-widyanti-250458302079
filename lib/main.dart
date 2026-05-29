import 'package:flutter/material.dart';
import 'package:news_appgetx/page/splash_screen.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  // warna tema applikasi
  static const Color navy = Color(0xFF6096B4);
  static const Color beige = Color(0xFFFFFDEC);

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "News App Z's",
      home: SplashScreenPage(),
    );
  }
}

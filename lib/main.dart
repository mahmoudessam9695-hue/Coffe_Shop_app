import 'package:coffe_shop/pages/splash.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const CoffeApp());
}

class CoffeApp extends StatelessWidget {
  const CoffeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CoffeApp',
      theme: ThemeData(primarySwatch: Colors.brown, useMaterial3: true),
      home: const Splash(), // 👈 هنا التعديل المهم
    );
  }
}

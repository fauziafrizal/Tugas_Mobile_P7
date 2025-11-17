import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'models/cart.dart';
import 'screens/productscreens.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => CartModel(),
      child: const MyApp(), // ← pakai const
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); // ← constructor sudah const

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Skincare Batik',
      debugShowCheckedModeBanner: false,
      themeMode: ThemeMode.system,

      // 🌞 Tema Batik Light
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF7E9D3),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF8B4513),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF8B4513),
          foregroundColor: Colors.white,
        ),
        cardColor: const Color(0xFFF1D7B6),
        useMaterial3: true,
      ),

      // 🌙 Tema Batik Dark
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF1A1A1A),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFFD4A762),
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF3E2C1B),
          foregroundColor: Colors.white,
        ),
        cardColor: const Color(0xFF2D2D2D),
        useMaterial3: true,
      ),

      home: const ProductScreen(), // ← pakai const
    );
  }
}

import 'package:flutter/material.dart';
import 'frontend/splash_screen.dart'; // Pastikan path ini sesuai dengan struktur foldermu

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'PT BAS Admin App',
      debugShowCheckedModeBanner: false, // Menghilangkan pita debug di pojok kanan atas
      theme: ThemeData(
        // Mengatur tema warna utama menjadi Hijau (Sesuai brand PT BAS)
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF006400),
          primary: const Color(0xFF006400),
        ),
        useMaterial3: true,
      ),
      // Aplikasi dimulai dari SplashScreen
      home: const SplashScreen(),
    );
  }
}
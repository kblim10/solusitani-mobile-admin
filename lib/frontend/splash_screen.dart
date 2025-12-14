import 'dart:async'; // Diperlukan untuk Timer
import 'package:flutter/material.dart';
import 'login_screen.dart'; // Pastikan kita mengimpor halaman tujuan

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // Warna sesuai request (Hijau Gelap)
  final Color primaryColor = const Color(0xFF006400); 

  @override
  void initState() {
    super.initState();
    // Memulai Timer selama 3 detik
    Timer(const Duration(seconds: 3), () {
      // Berpindah ke Halaman Login setelah 3 detik
      // Menggunakan pushReplacement agar user tidak bisa kembali ke Splash Screen
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: primaryColor,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            // Pastikan file gambar ada di assets/logo.png
            Image.asset(
              'assets/logo.png',
              width: 100,
              height: 100,
            ),
            const SizedBox(height: 16),
            const Text(
              'SolusiTani',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
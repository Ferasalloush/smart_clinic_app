import 'dart:async';

import 'package:flutter/material.dart';

// Login ekranını import ediyoruz
import 'login_screen.dart';

// Splash Screen widget'i
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

// Splash Screen state sınıfı
class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    // Splash ekranı başlatılır
    startSplash();
  }

  // Splash ekranını kontrol eden fonksiyon
  void startSplash() {
    // 3 saniye bekler
    Timer(const Duration(seconds: 3), () {
      // Login ekranına geçiş yapar
      Navigator.pushReplacement(
        context,

        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sayfanın ana yapısı
    return Scaffold(
      // Arka plan rengi
      backgroundColor: Colors.blue,

      // Sayfa içeriği
      body: Center(
        child: Column(
          // İçeriği ortalar
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // Hastane ikonu
            Container(
              padding: const EdgeInsets.all(30),

              decoration: BoxDecoration(
                color: Colors.white,

                borderRadius: BorderRadius.circular(30),
              ),

              child: const Icon(
                Icons.local_hospital,

                size: 100,
                color: Colors.blue,
              ),
            ),

            const SizedBox(height: 30),

            // Uygulama adı
            const Text(
              'Smart Clinic App',

              style: TextStyle(
                fontSize: 34,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),

            const SizedBox(height: 10),

            // Açıklama yazısı
            const Text(
              'Yapay Zeka Destekli Hastane Sistemi',

              style: TextStyle(fontSize: 18, color: Colors.white70),
            ),

            const SizedBox(height: 40),

            // Loading göstergesi
            const CircularProgressIndicator(color: Colors.white),
          ],
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

// Theme provider sınıfı
class ThemeProvider extends ChangeNotifier {
  // Dark mode açık mı kontrol eder
  bool isDarkMode = false;

  // Tema değiştirme fonksiyonu
  void toggleTheme() {
    // Tema değerini tersine çevirir
    isDarkMode = !isDarkMode;

    // Uygulamayı günceller
    notifyListeners();
  }

  // Açık tema ayarları
  ThemeData get lightTheme {
    return ThemeData.light().copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.blue,
        brightness: Brightness.light,
      ),
      scaffoldBackgroundColor: Colors.blue.shade50,
      cardColor: Colors.white,
      appBarTheme: const AppBarTheme(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        selectedItemColor: Colors.blue,
        unselectedItemColor: Colors.grey,
      ),
    );
  }

  // Koyu tema ayarları
  ThemeData get darkTheme {
    return ThemeData.dark().copyWith(
      colorScheme: ColorScheme.fromSeed(
        seedColor: Colors.pink,
        brightness: Brightness.dark,
      ),
      scaffoldBackgroundColor: Colors.black,
      cardColor: const Color(0xFF17131C),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFFE91E63),
        foregroundColor: Colors.white,
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: const Color(0xFF17131C),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),
      bottomNavigationBarTheme: const BottomNavigationBarThemeData(
        backgroundColor: Color(0xFF08080A),
        selectedItemColor: Colors.lightBlueAccent,
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Theme Provider dosyasını import ediyoruz
import 'providers/theme_provider.dart';

// Splash Screen ekranını import ediyoruz
import 'screens/splash_screen.dart';

// Uygulamanın başlangıç noktası
void main() {
  // Flutter uygulamasını çalıştırır
  runApp(const SmartClinicApp());
}

// Ana uygulama sınıfı
class SmartClinicApp extends StatelessWidget {
  const SmartClinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    // ThemeProvider bütün uygulamaya bağlanır
    return ChangeNotifierProvider(
      create: (context) => ThemeProvider(),

      child: Consumer<ThemeProvider>(
        builder: (context, themeProvider, child) {
          // MaterialApp uygulama yapısı
          return MaterialApp(
            // Sağ üst debug yazısını kaldırır
            debugShowCheckedModeBanner: false,

            // Uygulama başlığı
            title: 'Smart Clinic App',

            // Açık tema
            theme: themeProvider.lightTheme,

            // Koyu tema
            darkTheme: themeProvider.darkTheme,

            // Seçilen tema modu
            themeMode: themeProvider.isDarkMode
                ? ThemeMode.dark
                : ThemeMode.light,

            // İlk açılacak ekran
            home: const SplashScreen(),
          );
        },
      ),
    );
  }
}

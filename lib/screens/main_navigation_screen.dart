import 'package:flutter/material.dart';

import 'home_screen.dart';
import 'appointments_screen.dart';
import 'doctors_screen.dart';
import 'profile_screen.dart';

// Ana navigasyon ekranı
class MainNavigationScreen extends StatefulWidget {
  // Giriş yapan kullanıcının email bilgisi
  final String currentUserEmail;

  const MainNavigationScreen({super.key, required this.currentUserEmail});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

// Bottom Navigation state sınıfı
class _MainNavigationScreenState extends State<MainNavigationScreen> {
  // Seçili sayfa index değeri
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Alt menüde gösterilecek ekranlar
    final List<Widget> screens = [
      HomeScreen(currentUserEmail: widget.currentUserEmail),
      AppointmentsScreen(currentUserEmail: widget.currentUserEmail),
      const DoctorsScreen(),
      ProfileScreen(currentUserEmail: widget.currentUserEmail),
    ];

    // Sayfanın ana yapısı
    return Scaffold(
      // Seçilen ekranı gösterir
      body: screens[selectedIndex],

      // Alt navigasyon menüsü
      bottomNavigationBar: BottomNavigationBar(
        // Seçili index
        currentIndex: selectedIndex,

        // Seçilen elemanı günceller
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },

        backgroundColor: Theme.of(
          context,
        ).bottomNavigationBarTheme.backgroundColor,

        // Seçili ikon rengi
        selectedItemColor: Theme.of(
          context,
        ).bottomNavigationBarTheme.selectedItemColor,

        // Seçili olmayan ikon rengi
        unselectedItemColor: Theme.of(
          context,
        ).bottomNavigationBarTheme.unselectedItemColor,

        // Menü tipi
        type: BottomNavigationBarType.fixed,

        // Alt menü elemanları
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Ana Sayfa'),
          BottomNavigationBarItem(
            icon: Icon(Icons.list_alt),
            label: 'Randevularım',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.medical_services),
            label: 'Doktorlar',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profil'),
        ],
      ),
    );
  }
}

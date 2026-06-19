import 'package:flutter/material.dart';

import '../repositories/user_repository.dart';

// Main Navigation ekranını import ediyoruz
import 'main_navigation_screen.dart';

// Register ekranını import ediyoruz
import 'register_screen.dart';

// Login ekranı widget'i
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

// Login ekranının state sınıfı
class _LoginScreenState extends State<LoginScreen> {
  // Email bilgisini almak için controller
  final TextEditingController emailController = TextEditingController();

  // Şifre bilgisini almak için controller
  final TextEditingController passwordController = TextEditingController();

  // Kullanıcı işlemleri için repository nesnesi
  final UserRepository userRepository = UserRepository();

  // Login işlemini yapan fonksiyon
  Future<void> loginUser() async {
    // Kullanıcının yazdığı email bilgisini alır
    final String email = emailController.text.trim();

    // Kullanıcının yazdığı şifre bilgisini alır
    final String password = passwordController.text.trim();

    // Boş alan kontrolü yapar
    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen email ve şifre girin')),
      );

      return;
    }

    // SQLite veritabanında kullanıcı kontrolü yapar
    final user = await userRepository.loginUser(
      email: email,
      password: password,
    );

    if (!mounted) {
      return;
    }

    // Kullanıcı bulunamazsa hata mesajı gösterir
    if (user == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Email veya şifre hatalı')));

      return;
    }

    // Kullanıcı bulunduysa ana navigasyon ekranına email bilgisi ile geçer
    Navigator.pushReplacement(
      context,

      MaterialPageRoute(
        builder: (context) => MainNavigationScreen(
          // Giriş yapan kullanıcının email bilgisi gönderilir
          currentUserEmail: user.email,
        ),
      ),
    );
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Sayfanın ana yapısı
    return Scaffold(
      // Sayfanın arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Sayfa içeriği
      body: Center(
        // Küçük ekranlarda taşmayı engeller
        child: SingleChildScrollView(
          child: Padding(
            // Dış boşluk
            padding: const EdgeInsets.all(25),

            // Login kartı
            child: Container(
              // Kart genişliği
              width: 400,

              // Kart iç boşluğu
              padding: const EdgeInsets.all(25),

              // Kart tasarımı
              decoration: BoxDecoration(
                // Kart rengi
                color: Theme.of(context).cardColor,

                // Köşe yuvarlama
                borderRadius: BorderRadius.circular(20),

                // Gölge efekti
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),

                    blurRadius: 10,
                  ),
                ],
              ),

              // Kart içeriği
              child: Column(
                mainAxisSize: MainAxisSize.min,

                children: [
                  // Hastane ikonu
                  const Icon(
                    Icons.local_hospital,

                    size: 90,
                    color: Colors.blue,
                  ),

                  const SizedBox(height: 20),

                  // Uygulama başlığı
                  const Text(
                    'Smart Clinic App',

                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  // Açıklama yazısı
                  const Text(
                    'Yapay Zeka Destekli Hastane Sistemi',

                    style: TextStyle(fontSize: 16, color: Colors.grey),

                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 35),

                  // Email giriş alanı
                  TextField(
                    // Controller bağlantısı
                    controller: emailController,

                    // Email klavyesi açılır
                    keyboardType: TextInputType.emailAddress,

                    // Input tasarımı
                    decoration: InputDecoration(
                      // Alan başlığı
                      labelText: 'Email',

                      // Sol ikon
                      prefixIcon: const Icon(Icons.email),

                      // Kenarlık tasarımı
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Şifre giriş alanı
                  TextField(
                    // Controller bağlantısı
                    controller: passwordController,

                    // Şifreyi gizler
                    obscureText: true,

                    // Input tasarımı
                    decoration: InputDecoration(
                      // Alan başlığı
                      labelText: 'Şifre',

                      // Sol ikon
                      prefixIcon: const Icon(Icons.lock),

                      // Kenarlık tasarımı
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Giriş yap butonu
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      // Butona basılınca login işlemi çalışır
                      onPressed: loginUser,

                      // Buton tasarımı
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      // Buton yazısı
                      child: const Text(
                        'Giriş Yap',

                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Register ekranına yönlendirme alanı
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,

                    children: [
                      // Normal yazı
                      const Text('Hesabın yok mu?'),

                      // Kayıt ol butonu
                      TextButton(
                        onPressed: () {
                          // Register ekranına geçiş yapar
                          Navigator.push(
                            context,

                            MaterialPageRoute(
                              builder: (context) => const RegisterScreen(),
                            ),
                          );
                        },

                        // Buton yazısı
                        child: const Text('Kayıt Ol'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

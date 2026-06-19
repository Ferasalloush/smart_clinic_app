import 'package:flutter/material.dart';

import '../models/user_model.dart';
import '../repositories/user_repository.dart';

// Kayıt ekranı widget'i
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

// Register ekranının state sınıfı
class _RegisterScreenState extends State<RegisterScreen> {
  // Kullanıcının ad soyad bilgisini tutar
  final TextEditingController nameController = TextEditingController();

  // Kullanıcının email bilgisini tutar
  final TextEditingController emailController = TextEditingController();

  // Kullanıcının şifre bilgisini tutar
  final TextEditingController passwordController = TextEditingController();

  // Kullanıcı işlemleri için repository nesnesi
  final UserRepository userRepository = UserRepository();

  // Kayıt işlemini yapan fonksiyon
  Future<void> registerUser() async {
    // Kullanıcının yazdığı değerleri alır
    final String name = nameController.text.trim();
    final String email = emailController.text.trim();
    final String password = passwordController.text.trim();

    // Boş alan kontrolü
    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Lütfen tüm alanları doldurun')),
      );
      return;
    }

    // Email daha önce kayıtlı mı kontrol eder
    final existingUser = await userRepository.getUserByEmail(email);

    if (!mounted) {
      return;
    }

    if (existingUser != null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Bu email zaten kayıtlı')));
      return;
    }

    // Yeni kullanıcı modeli oluşturur
    final UserModel newUser = UserModel(
      name: name,
      email: email,
      password: password,
      phone: '',
      birthDate: '',
    );

    // Kullanıcıyı SQLite veritabanına kaydeder
    await userRepository.insertUser(newUser);

    if (!mounted) {
      return;
    }

    // Başarılı kayıt mesajı gösterir
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Kayıt başarıyla oluşturuldu')),
    );

    // Kayıt sonrası login ekranına geri döner
    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Scaffold ana sayfa yapısını oluşturur
    return Scaffold(
      // Sayfanın arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Sayfa içeriği
      body: Center(
        // Klavye açıldığında taşmayı önler
        child: SingleChildScrollView(
          child: Padding(
            // Sayfa boşluk ayarı
            padding: const EdgeInsets.all(25),

            // Beyaz kayıt kartı
            child: Container(
              // Kart genişliği
              width: 420,

              // Kart iç boşluğu
              padding: const EdgeInsets.all(25),

              // Kart tasarımı
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                borderRadius: BorderRadius.circular(20),

                // Kart gölgesi
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),
                    blurRadius: 10,
                  ),
                ],
              ),

              // Kart içindeki tüm bileşenler
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Kullanıcı ekleme ikonu
                  const Icon(Icons.person_add, size: 90, color: Colors.blue),

                  const SizedBox(height: 20),

                  // Başlık yazısı
                  const Text(
                    'Kayıt Ol',
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 10),

                  // Açıklama yazısı
                  const Text(
                    'Yeni hesap oluştur',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),

                  const SizedBox(height: 30),

                  // Ad soyad giriş alanı
                  TextField(
                    controller: nameController,
                    decoration: InputDecoration(
                      labelText: 'Ad Soyad',
                      prefixIcon: const Icon(Icons.person),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Email giriş alanı
                  TextField(
                    controller: emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: const Icon(Icons.email),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Şifre giriş alanı
                  TextField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: InputDecoration(
                      labelText: 'Şifre',
                      prefixIcon: const Icon(Icons.lock),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Kayıt ol butonu
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton(
                      // Butona basınca kayıt fonksiyonu çalışır
                      onPressed: registerUser,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: const Text(
                        'Kayıt Ol',
                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Login ekranına geri dönme alanı
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Text('Zaten hesabın var mı?'),

                      TextButton(
                        onPressed: () {
                          // Önceki sayfaya döner
                          Navigator.pop(context);
                        },
                        child: const Text('Giriş Yap'),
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

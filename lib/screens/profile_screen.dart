import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Theme provider dosyasını import ediyoruz
import '../providers/theme_provider.dart';

// Kullanıcı model ve repository dosyalarını import ediyoruz
import '../models/user_model.dart';
import '../repositories/user_repository.dart';

// Login ekranını import ediyoruz
import 'login_screen.dart';

// Profil ekranı widget'i
class ProfileScreen extends StatefulWidget {
  // Giriş yapan kullanıcının email bilgisi
  final String currentUserEmail;

  // Constructor
  const ProfileScreen({super.key, required this.currentUserEmail});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

// Profil ekranının state sınıfı
class _ProfileScreenState extends State<ProfileScreen> {
  // Kullanıcı repository nesnesi
  final UserRepository userRepository = UserRepository();

  // Veritabanından gelen gerçek kullanıcı bilgisi
  UserModel? currentUser;

  // Sayfa yüklenme durumunu tutar
  bool isLoading = true;

  // Kullanıcı adı controller
  final TextEditingController nameController = TextEditingController();

  // Email controller
  final TextEditingController emailController = TextEditingController();

  // Telefon controller
  final TextEditingController phoneController = TextEditingController();

  // Doğum tarihi controller
  final TextEditingController birthController = TextEditingController();

  @override
  void initState() {
    super.initState();

    // Sayfa açıldığında kullanıcı bilgilerini SQLite'tan getirir
    loadUserData();
  }

  // Kullanıcı bilgilerini SQLite veritabanından getirir
  Future<void> loadUserData() async {
    // Email bilgisine göre kullanıcıyı bulur
    currentUser = await userRepository.getUserByEmail(widget.currentUserEmail);

    if (!mounted) {
      return;
    }

    // Kullanıcı bulunduysa bilgileri alanlara yazılır
    if (currentUser != null) {
      nameController.text = currentUser!.name;

      emailController.text = currentUser!.email;

      phoneController.text = currentUser!.phone;

      birthController.text = currentUser!.birthDate;
    }

    // Yüklenme işlemi biter
    setState(() {
      isLoading = false;
    });
  }

  // Profil bilgilerini SQLite veritabanında günceller
  Future<void> saveProfile() async {
    // Kullanıcı yoksa işlem yapılmaz
    if (currentUser == null) {
      return;
    }

    // Güncellenecek kullanıcı modeli oluşturulur
    final UserModel updatedUser = UserModel(
      id: currentUser!.id,

      name: nameController.text.trim(),

      email: currentUser!.email,

      password: currentUser!.password,

      phone: phoneController.text.trim(),

      birthDate: birthController.text.trim(),
    );

    // Kullanıcı bilgileri SQLite içinde güncellenir
    await userRepository.updateUser(updatedUser);

    if (!mounted) {
      return;
    }

    // Ekrandaki kullanıcı bilgisi güncellenir
    setState(() {
      currentUser = updatedUser;
    });

    // Bilgilendirme mesajı
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profil başarıyla güncellendi')),
    );
  }

  @override
  void dispose() {
    // Controller bellek temizliği yapılır
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    birthController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Tema yönetimi için provider nesnesi
    final themeProvider = Provider.of<ThemeProvider>(context);

    // Sayfanın ana yapısı
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      appBar: AppBar(
        title: const Text('Profil'),

        centerTitle: true,

        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),

      body: isLoading
          ? const Center(child: CircularProgressIndicator())
          : currentUser == null
          ? const Center(
              child: Text(
                'Kullanıcı bilgisi bulunamadı',
                style: TextStyle(fontSize: 18),
              ),
            )
          : SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(20),

                child: Column(
                  children: [
                    // Profil resmi alanı
                    Container(
                      padding: const EdgeInsets.all(25),

                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,

                        borderRadius: BorderRadius.circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),

                            blurRadius: 8,
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
                          const CircleAvatar(
                            radius: 60,

                            backgroundColor: Colors.pink,

                            child: Icon(
                              Icons.person,

                              size: 70,
                              color: Colors.white,
                            ),
                          ),

                          const SizedBox(height: 20),

                          Text(
                            nameController.text,

                            style: const TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 10),

                          const Text(
                            'Smart Clinic Kullanıcısı',

                            style: TextStyle(fontSize: 16, color: Colors.grey),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Tema değiştirme alanı
                    Container(
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,

                        borderRadius: BorderRadius.circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),

                            blurRadius: 8,
                          ),
                        ],
                      ),

                      child: Row(
                        children: [
                          Icon(
                            themeProvider.isDarkMode
                                ? Icons.dark_mode
                                : Icons.light_mode,

                            color: Colors.pink,
                          ),

                          const SizedBox(width: 15),

                          Expanded(
                            child: Text(
                              themeProvider.isDarkMode
                                  ? 'Koyu Tema'
                                  : 'Açık Tema',

                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),

                          Switch(
                            value: themeProvider.isDarkMode,

                            onChanged: (value) {
                              themeProvider.toggleTheme();
                            },
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 25),

                    // Bilgi düzenleme alanı
                    Container(
                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,

                        borderRadius: BorderRadius.circular(20),

                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.1),

                            blurRadius: 8,
                          ),
                        ],
                      ),

                      child: Column(
                        children: [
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

                          TextField(
                            controller: emailController,
                            readOnly: true,

                            decoration: InputDecoration(
                              labelText: 'Email',

                              prefixIcon: const Icon(Icons.email),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          TextField(
                            controller: phoneController,

                            decoration: InputDecoration(
                              labelText: 'Telefon',

                              prefixIcon: const Icon(Icons.phone),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),

                          const SizedBox(height: 20),

                          TextField(
                            controller: birthController,

                            decoration: InputDecoration(
                              labelText: 'Doğum Tarihi',

                              prefixIcon: const Icon(Icons.calendar_month),

                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                          ),

                          const SizedBox(height: 30),

                          // Kaydet butonu
                          SizedBox(
                            width: double.infinity,
                            height: 55,

                            child: ElevatedButton(
                              // Butona basıldığında SQLite güncellenir
                              onPressed: saveProfile,

                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.pink,
                              ),

                              child: const Text(
                                'Bilgileri Kaydet',

                                style: TextStyle(
                                  fontSize: 18,
                                  color: Colors.white,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 30),

                    // Çıkış yap butonu
                    SizedBox(
                      width: double.infinity,
                      height: 55,

                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushAndRemoveUntil(
                            context,

                            MaterialPageRoute(
                              builder: (context) => const LoginScreen(),
                            ),

                            (route) => false,
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.red,
                        ),

                        icon: const Icon(Icons.logout, color: Colors.white),

                        label: const Text(
                          'Çıkış Yap',

                          style: TextStyle(fontSize: 18, color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

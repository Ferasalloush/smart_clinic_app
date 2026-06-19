import 'package:flutter/material.dart';

import 'randevu_screen.dart';
import 'appointments_screen.dart';
import 'doctors_screen.dart';
import 'ai_screen.dart';
import 'profile_screen.dart';

// Randevu model ve repository dosyalarını import ediyoruz
import '../models/appointment_model.dart';
import '../services/appointment_service.dart';

// Arama sonuçları ekranını import ediyoruz
import 'search_results_screen.dart';

// Ana ekran widget'i
class HomeScreen extends StatefulWidget {
  // Giriş yapan kullanıcının email bilgisi
  final String currentUserEmail;

  const HomeScreen({super.key, required this.currentUserEmail});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// Ana ekranın state sınıfı
class _HomeScreenState extends State<HomeScreen> {
  // Randevu iş kuralları için servis nesnesi
  final AppointmentService appointmentService = AppointmentService();

  // Arama alanındaki yazıyı tutar
  final TextEditingController searchController = TextEditingController();

  // Son randevuları tutan liste
  List<AppointmentModel> recentAppointments = [];

  // Yüklenme durumu
  bool isLoadingAppointments = true;

  @override
  void initState() {
    super.initState();

    // Sayfa açıldığında son randevuları SQLite'tan getirir
    loadRecentAppointments();
  }

  // SQLite veritabanından son randevuları getirir
  Future<void> loadRecentAppointments() async {
    final List<AppointmentModel> appointments = await appointmentService
        .getUpcomingAppointmentsByUserEmail(widget.currentUserEmail, limit: 2);

    if (!mounted) {
      return;
    }

    // Ekranı günceller
    setState(() {
      recentAppointments = appointments;

      isLoadingAppointments = false;
    });
  }

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Ekran genişliğini alır
    double screenWidth = MediaQuery.of(context).size.width;

    // Mobil kontrolü
    bool isMobile = screenWidth < 600;

    // Arama sonuçları ekranını açan fonksiyon
    void openSearchResults() {
      // Kullanıcının yazdığı arama metnini alır
      final String searchText = searchController.text.trim();

      // Arama alanı boşsa uyarı verir
      if (searchText.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Lütfen arama metni girin')),
        );

        return;
      }

      // Arama sonuçları ekranına geçiş yapar
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => SearchResultsScreen(
            searchText: searchText,

            // Kullanıcı email bilgisi gönderilir
            currentUserEmail: widget.currentUserEmail,
          ),
        ),
      );
    }

    // Sayfanın ana yapısı
    return Scaffold(
      // Sayfa arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Üst AppBar alanı
      appBar: AppBar(
        // Başlık yazısı
        title: const Text('Smart Clinic App'),

        centerTitle: true,

        // AppBar rengi
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,

        // Bildirim ikonu
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.notifications)),
        ],
      ),

      // Sayfa içeriği
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              // Hoş geldiniz kartı
              Container(
                width: double.infinity,

                padding: const EdgeInsets.all(25),

                decoration: BoxDecoration(
                  // Gradient tasarımı
                  gradient: const LinearGradient(
                    colors: [Colors.blue, Colors.lightBlue],
                  ),

                  borderRadius: BorderRadius.circular(25),
                ),

                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,

                  children: [
                    // Hoş geldiniz yazısı
                    const Text(
                      'Hoş Geldiniz 👋',

                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),

                    const SizedBox(height: 10),

                    // Açıklama yazısı
                    const Text(
                      'Yapay Zeka Destekli Hastane ve Klinik Sistemi',

                      style: TextStyle(fontSize: 16, color: Colors.white),
                    ),

                    const SizedBox(height: 20),

                    // Arama kutusu
                    TextField(
                      // Arama controller bağlantısı
                      controller: searchController,

                      // Klavyeden Enter basılınca arama yapar
                      onSubmitted: (value) {
                        openSearchResults();
                      },

                      decoration: InputDecoration(
                        hintText: 'Doktor, hastane veya bölüm ara',

                        prefixIcon: const Icon(Icons.search),

                        // Sağ taraftaki arama butonu
                        suffixIcon: IconButton(
                          onPressed: () {
                            // Arama fonksiyonunu çalıştırır
                            openSearchResults();
                          },

                          icon: const Icon(Icons.arrow_forward),
                        ),

                        filled: true,
                        fillColor: Theme.of(context).cardColor,

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(15),

                          borderSide: BorderSide.none,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Hızlı işlemler başlığı
              const Text(
                'Hızlı İşlemler',

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 20),

              // Menü kartları
              GridView.count(
                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                // Mobilde 2 sütun
                crossAxisCount: isMobile ? 2 : 3,

                crossAxisSpacing: 15,
                mainAxisSpacing: 15,

                // Kart boyutu
                childAspectRatio: isMobile ? 1 : 1.3,

                children: [
                  // Randevu kartı
                  buildMenuCard(
                    context: context,

                    icon: Icons.calendar_month,

                    title: 'Randevu Al',

                    color: Colors.blue,

                    onTap: () async {
                      await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => RandevuScreen(
                            // Kullanıcı email bilgisi gönderilir
                            currentUserEmail: widget.currentUserEmail,
                          ),
                        ),
                      );

                      // Randevu ekranından dönünce son randevuları yeniler
                      loadRecentAppointments();
                    },
                  ),

                  // Randevularım kartı
                  buildMenuCard(
                    context: context,

                    icon: Icons.list_alt,

                    title: 'Randevularım',

                    color: Colors.green,

                    onTap: () async {
                      await Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => AppointmentsScreen(
                            // Kullanıcı email bilgisi gönderilir
                            currentUserEmail: widget.currentUserEmail,
                          ),
                        ),
                      );

                      // Randevularım ekranından dönünce listeyi yeniler
                      loadRecentAppointments();
                    },
                  ),

                  // Doktorlar kartı
                  buildMenuCard(
                    context: context,

                    icon: Icons.medical_services,

                    title: 'Doktorlar',

                    color: Colors.orange,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const DoctorsScreen(),
                        ),
                      );
                    },
                  ),

                  // AI kartı
                  buildMenuCard(
                    context: context,

                    icon: Icons.smart_toy,

                    title: 'AI Analizi',

                    color: Colors.deepPurple,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => const AiScreen(),
                        ),
                      );
                    },
                  ),

                  // Profil kartı
                  buildMenuCard(
                    context: context,

                    icon: Icons.person,

                    title: 'Profil',

                    color: Colors.pink,

                    onTap: () {
                      Navigator.push(
                        context,

                        MaterialPageRoute(
                          builder: (context) => ProfileScreen(
                            // Kullanıcı email bilgisi gönderilir
                            currentUserEmail: widget.currentUserEmail,
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Son randevular başlığı
              const Text(
                'Son Randevular',

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              // Son randevular yüklenirken bekleme göstergesi
              if (isLoadingAppointments)
                const Center(child: CircularProgressIndicator())
              // Randevu yoksa bilgi mesajı gösterilir
              else if (recentAppointments.isEmpty)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    color: Theme.of(context).cardColor,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.08),
                        blurRadius: 8,
                      ),
                    ],
                  ),
                  child: const Text(
                    'Henüz randevu bulunmuyor',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),
                )
              // SQLite'tan gelen son randevular gösterilir
              else
                Column(
                  children: recentAppointments.map((appointment) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 15),

                      child: buildRecentAppointmentCard(
                        hospital: appointment.hospital,

                        branch: appointment.branch,

                        doctor: appointment.doctor,

                        date: '${appointment.date} - ${appointment.time}',
                      ),
                    );
                  }).toList(),
                ),

              const SizedBox(height: 30),

              // AI önerileri başlığı
              const Text(
                'AI Sağlık Önerileri',

                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),

              const SizedBox(height: 15),

              // AI öneri kartı
              buildAiSuggestionCard(
                icon: Icons.water_drop,
                title: 'Bol Su İçin',
                description: 'Günlük en az 2 litre su tüketmeniz önerilir.',
              ),

              const SizedBox(height: 15),

              // AI öneri kartı
              buildAiSuggestionCard(
                icon: Icons.directions_walk,
                title: 'Günlük Yürüyüş',
                description:
                    'Her gün 30 dakika yürüyüş sağlığınız için faydalıdır.',
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Menü kartı widget'i
  Widget buildMenuCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,

      borderRadius: BorderRadius.circular(20),

      child: Container(
        decoration: BoxDecoration(
          color: color,

          borderRadius: BorderRadius.circular(20),

          // Kart gölgesi
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
            ),
          ],
        ),

        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            // Menü ikonu
            Icon(icon, size: 45, color: Colors.white),

            const SizedBox(height: 12),

            // Menü yazısı
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),

              child: Text(
                title,

                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Son randevu kartı
  Widget buildRecentAppointmentCard({
    required String hospital,
    required String branch,
    required String doctor,
    required String date,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          // Hastane adı
          Text(
            hospital,

            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          // Bölüm bilgisi
          Text('Bölüm: $branch'),

          const SizedBox(height: 5),

          // Doktor bilgisi
          Text('Doktor: $doctor'),

          const SizedBox(height: 5),

          // Tarih bilgisi
          Text('Tarih: $date'),
        ],
      ),
    );
  }

  // AI öneri kartı
  Widget buildAiSuggestionCard({
    required IconData icon,
    required String title,
    required String description,
  }) {
    return Container(
      width: double.infinity,

      padding: const EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 8),
        ],
      ),

      child: Row(
        children: [
          // Sol ikon alanı
          Container(
            padding: const EdgeInsets.all(15),

            decoration: BoxDecoration(
              color: Colors.blue.shade100,

              borderRadius: BorderRadius.circular(15),
            ),

            child: Icon(icon, color: Colors.blue, size: 35),
          ),

          const SizedBox(width: 15),

          // Yazı alanı
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // Başlık yazısı
                Text(
                  title,

                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 5),

                // Açıklama yazısı
                Text(description, style: const TextStyle(color: Colors.grey)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';

// Doktorlar ekranı widget'i
class DoctorsScreen extends StatefulWidget {
  // Constructor
  const DoctorsScreen({super.key});

  @override
  State<DoctorsScreen> createState() => _DoctorsScreenState();
}

// Doktorlar ekranının state sınıfı
class _DoctorsScreenState extends State<DoctorsScreen> {
  // Arama işlemi için controller
  final TextEditingController searchController = TextEditingController();

  // Tüm doktor listesini tutar
  final List<Map<String, String>> doctors = [
    // Doktor bilgileri
    {
      'name': 'Dr. Ahmet Yılmaz',
      'branch': 'Kardiyoloji',
      'hospital': 'Başakşehir Şehir Hastanesi',
    },

    {
      'name': 'Dr. Ayşe Demir',
      'branch': 'Dermatoloji',
      'hospital': 'Medicana Hastanesi',
    },

    {
      'name': 'Dr. Mehmet Kaya',
      'branch': 'Ortopedi',
      'hospital': 'Smart Klinik',
    },

    {
      'name': 'Dr. Elif Şahin',
      'branch': 'Göz Hastalıkları',
      'hospital': 'İstanbul Devlet Hastanesi',
    },

    {
      'name': 'Dr. Hasan Çelik',
      'branch': 'Dahiliye',
      'hospital': 'Acıbadem Hastanesi',
    },
  ];

  // Filtrelenmiş doktor listesini tutar
  List<Map<String, String>> filteredDoctors = [];

  @override
  void initState() {
    // İlk çalışan method
    super.initState();

    // Başlangıçta tüm doktorları gösterir
    filteredDoctors = doctors;
  }

  // Doktor arama fonksiyonu
  void searchDoctor(String value) {
    setState(() {
      // Listeyi filtreler
      filteredDoctors = doctors.where((doctor) {
        // Doktor adı küçük harfe çevrilir
        final doctorName = doctor['name']!.toLowerCase();

        // Bölüm adı küçük harfe çevrilir
        final branch = doctor['branch']!.toLowerCase();

        // Hastane adı küçük harfe çevrilir
        final hospital = doctor['hospital']!.toLowerCase();

        // Kullanıcının yazdığı metin
        final searchText = value.toLowerCase();

        // İçinde geçen sonuçları gösterir
        return doctorName.contains(searchText) ||
            branch.contains(searchText) ||
            hospital.contains(searchText);
      }).toList();
    });
  }

  @override
  void dispose() {
    searchController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Sayfanın ana yapısı
    return Scaffold(
      // Üst AppBar alanı
      appBar: AppBar(
        // Başlık yazısı
        title: const Text('Doktorlar'),

        // Başlığı ortalar
        centerTitle: true,

        // AppBar rengi
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),

      // Sayfa arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Sayfa içeriği
      body: Padding(
        // Sayfa boşluğu
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            // Doktor arama kutusu
            TextField(
              // Controller bağlantısı
              controller: searchController,

              // Yazı değiştikçe çalışır
              onChanged: searchDoctor,

              // Input tasarımı
              decoration: InputDecoration(
                // Placeholder yazısı
                hintText: 'Doktor, bölüm veya hastane ara',

                // Sol ikon
                prefixIcon: const Icon(Icons.search),

                // Beyaz arka plan
                filled: true,
                fillColor: Theme.of(context).cardColor,

                // Kenarlık tasarımı
                border: OutlineInputBorder(
                  // Köşe yuvarlama
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Doktor listesi alanı
            Expanded(
              child: ListView.builder(
                // Liste eleman sayısı
                itemCount: filteredDoctors.length,

                itemBuilder: (context, index) {
                  // Seçilen doktor bilgisi
                  final doctor = filteredDoctors[index];

                  // Doktor kartı
                  return Container(
                    // Kart dış boşluğu
                    margin: const EdgeInsets.only(bottom: 20),

                    // Kart iç boşluğu
                    padding: const EdgeInsets.all(20),

                    // Kart tasarımı
                    decoration: BoxDecoration(
                      // Kart rengi
                      color: Theme.of(context).cardColor,

                      // Köşe yuvarlama
                      borderRadius: BorderRadius.circular(20),

                      // Kart gölgesi
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.1),

                          blurRadius: 8,
                        ),
                      ],
                    ),

                    child: Row(
                      children: [
                        // Doktor profil ikonu
                        CircleAvatar(
                          radius: 35,

                          backgroundColor: Colors.orange,

                          child: const Icon(
                            Icons.person,

                            color: Colors.white,
                            size: 40,
                          ),
                        ),

                        const SizedBox(width: 20),

                        // Doktor bilgileri alanı
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,

                            children: [
                              // Doktor adı
                              Text(
                                doctor['name']!,

                                style: const TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              const SizedBox(height: 10),

                              // Bölüm bilgisi
                              Row(
                                children: [
                                  const Icon(
                                    Icons.medical_services,

                                    color: Colors.blue,
                                  ),

                                  const SizedBox(width: 10),

                                  Text(doctor['branch']!),
                                ],
                              ),

                              const SizedBox(height: 8),

                              // Hastane bilgisi
                              Row(
                                children: [
                                  const Icon(
                                    Icons.local_hospital,

                                    color: Colors.green,
                                  ),

                                  const SizedBox(width: 10),

                                  // Hastane adı
                                  Expanded(child: Text(doctor['hospital']!)),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

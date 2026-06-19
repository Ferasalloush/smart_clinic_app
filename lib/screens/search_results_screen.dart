import 'package:flutter/material.dart';

import 'randevu_screen.dart';

// Arama sonuçları ekranı
class SearchResultsScreen extends StatelessWidget {
  // Giriş yapan kullanıcının email bilgisi
  final String currentUserEmail;

  // Arama metni
  final String searchText;

  // Constructor
  const SearchResultsScreen({
    super.key,

    required this.currentUserEmail,
    required this.searchText,
  });

  // Örnek doktor / hastane / bölüm listesi
  final List<Map<String, String>> searchData = const [
    {
      'doctor': 'Dr. Ahmet Yılmaz',
      'branch': 'Kardiyoloji',
      'hospital': 'Başakşehir Şehir Hastanesi',
    },
    {
      'doctor': 'Dr. Ayşe Demir',
      'branch': 'Dermatoloji',
      'hospital': 'Medicana Hastanesi',
    },
    {
      'doctor': 'Dr. Mehmet Kaya',
      'branch': 'Ortopedi',
      'hospital': 'Smart Klinik',
    },
    {
      'doctor': 'Dr. Elif Şahin',
      'branch': 'Göz Hastalıkları',
      'hospital': 'İstanbul Devlet Hastanesi',
    },
    {
      'doctor': 'Dr. Hasan Çelik',
      'branch': 'Dahiliye',
      'hospital': 'Acıbadem Hastanesi',
    },
  ];

  @override
  Widget build(BuildContext context) {
    // Kullanıcının yazdığı metni küçük harfe çevirir
    final String query = searchText.toLowerCase();

    // Arama sonucuna göre listeyi filtreler
    final List<Map<String, String>> filteredResults = searchData.where((item) {
      final doctor = item['doctor']!.toLowerCase();

      final branch = item['branch']!.toLowerCase();

      final hospital = item['hospital']!.toLowerCase();

      // Doktor, bölüm veya hastane içinde arama yapar
      return doctor.contains(query) ||
          branch.contains(query) ||
          hospital.contains(query);
    }).toList();

    // Sayfanın ana yapısı
    return Scaffold(
      // Üst başlık alanı
      appBar: AppBar(
        title: const Text('Arama Sonuçları'),

        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),

      // Sayfa arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Sayfa içeriği
      body: Padding(
        padding: const EdgeInsets.all(20),

        child: filteredResults.isEmpty
            // Sonuç bulunamazsa gösterilecek alan
            ? Center(
                child: Text(
                  'Sonuç bulunamadı: $searchText',

                  textAlign: TextAlign.center,

                  style: const TextStyle(fontSize: 18),
                ),
              )
            // Sonuç varsa liste gösterilir
            : ListView.builder(
                itemCount: filteredResults.length,

                itemBuilder: (context, index) {
                  // Seçilen sonuç
                  final result = filteredResults[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 20),

                    padding: const EdgeInsets.all(20),

                    // Kart tasarımı
                    decoration: BoxDecoration(
                      color: Theme.of(context).cardColor,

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
                      crossAxisAlignment: CrossAxisAlignment.start,

                      children: [
                        // Doktor adı
                        Text(
                          result['doctor']!,

                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 12),

                        // Bölüm bilgisi
                        Row(
                          children: [
                            const Icon(
                              Icons.medical_services,

                              color: Colors.blue,
                            ),

                            const SizedBox(width: 10),

                            Text(result['branch']!),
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

                            Expanded(child: Text(result['hospital']!)),
                          ],
                        ),

                        const SizedBox(height: 20),

                        // Randevu alma butonu
                        SizedBox(
                          width: double.infinity,
                          height: 50,

                          child: ElevatedButton.icon(
                            onPressed: () {
                              // Randevu ekranına geçiş yapar
                              Navigator.push(
                                context,

                                MaterialPageRoute(
                                  builder: (context) => RandevuScreen(
                                    // Kullanıcı email bilgisi gönderilir
                                    currentUserEmail: currentUserEmail,

                                    // Seçilen hastane bilgisi gönderilir
                                    initialHospital: result['hospital'],

                                    // Seçilen bölüm bilgisi gönderilir
                                    initialBranch: result['branch'],

                                    // Seçilen doktor bilgisi gönderilir
                                    initialDoctor: result['doctor'],
                                  ),
                                ),
                              );
                            },

                            icon: const Icon(
                              Icons.calendar_month,

                              color: Colors.white,
                            ),

                            label: const Text(
                              'Randevu Al',

                              style: TextStyle(color: Colors.white),
                            ),

                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.blue,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
      ),
    );
  }
}

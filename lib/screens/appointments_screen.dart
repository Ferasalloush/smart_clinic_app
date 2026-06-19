import 'package:flutter/material.dart';

import '../models/appointment_model.dart';
import '../repositories/appointment_repository.dart';

// Randevularım ekranı
class AppointmentsScreen extends StatefulWidget {
  // Giriş yapan kullanıcının email bilgisi
  final String currentUserEmail;

  const AppointmentsScreen({super.key, required this.currentUserEmail});

  @override
  State<AppointmentsScreen> createState() => _AppointmentsScreenState();
}

// Randevularım ekranının state sınıfı
class _AppointmentsScreenState extends State<AppointmentsScreen> {
  // Repository nesnesi
  final AppointmentRepository appointmentRepository = AppointmentRepository();

  // Randevu listesi
  List<AppointmentModel> appointments = [];

  // Sayfa açıldığında çalışır
  @override
  void initState() {
    super.initState();

    // Randevuları yükler
    loadAppointments();
  }

  // SQLite veritabanından randevuları getirir
  Future<void> loadAppointments() async {
    // Sadece giriş yapan kullanıcının randevularını getirir
    final data = await appointmentRepository.getAppointmentsByUserEmail(
      widget.currentUserEmail,
    );

    if (!mounted) {
      return;
    }

    // State güncellenir
    setState(() {
      appointments = data;
    });
  }

  // Randevu silme fonksiyonu
  Future<void> deleteAppointment(int id) async {
    // SQLite üzerinden siler
    await appointmentRepository.deleteAppointment(id);

    // Listeyi tekrar yükler
    await loadAppointments();

    if (!mounted) {
      return;
    }

    // Bilgilendirme mesajı gösterir
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text('Randevu silindi')));
  }

  @override
  Widget build(BuildContext context) {
    // Sayfanın ana yapısı
    return Scaffold(
      // Üst başlık alanı
      appBar: AppBar(
        title: const Text('Randevularım'),

        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),

      // Sayfa arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Liste boşsa gösterilecek alan
      body: appointments.isEmpty
          ? const Center(
              child: Text(
                'Henüz randevu bulunmuyor',

                style: TextStyle(fontSize: 18),
              ),
            )
          // Liste doluysa gösterilecek alan
          : ListView.builder(
              padding: const EdgeInsets.all(20),

              itemCount: appointments.length,

              itemBuilder: (context, index) {
                // Seçilen randevu
                final appointment = appointments[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 20),

                  padding: const EdgeInsets.all(20),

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
                      // Hastane adı
                      Text(
                        appointment.hospital,

                        style: const TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 15),

                      // Bölüm bilgisi
                      Row(
                        children: [
                          const Icon(Icons.local_hospital, color: Colors.blue),

                          const SizedBox(width: 10),

                          Text(appointment.branch),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Doktor bilgisi
                      Row(
                        children: [
                          const Icon(Icons.person, color: Colors.green),

                          const SizedBox(width: 10),

                          Text(appointment.doctor),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Tarih bilgisi
                      Row(
                        children: [
                          const Icon(
                            Icons.calendar_month,
                            color: Colors.orange,
                          ),

                          const SizedBox(width: 10),

                          Text(appointment.date),
                        ],
                      ),

                      const SizedBox(height: 10),

                      // Saat bilgisi
                      Row(
                        children: [
                          const Icon(Icons.access_time, color: Colors.red),

                          const SizedBox(width: 10),

                          Text(appointment.time),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Randevu silme butonu
                      SizedBox(
                        width: double.infinity,
                        height: 50,

                        child: ElevatedButton.icon(
                          // Butona basıldığında çalışır
                          onPressed: () async {
                            // Silme onay penceresi açılır
                            final bool? result = await showDialog<bool>(
                              context: context,

                              builder: (context) {
                                return AlertDialog(
                                  title: const Text('Randevu Sil'),

                                  content: const Text(
                                    'Randevuyu silmek istediğinize emin misiniz?',
                                  ),

                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context, false);
                                      },

                                      child: const Text('İptal'),
                                    ),

                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context, true);
                                      },

                                      child: const Text('Sil'),
                                    ),
                                  ],
                                );
                              },
                            );

                            // Kullanıcı onay verdiyse siler
                            if (result == true) {
                              deleteAppointment(appointment.id!);
                            }
                          },

                          // Buton tasarımı
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.red,
                          ),

                          // Buton ikonu
                          icon: const Icon(Icons.delete, color: Colors.white),

                          // Buton yazısı
                          label: const Text(
                            'Randevuyu Sil',

                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}

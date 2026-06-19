import 'package:flutter/material.dart';

import '../services/appointment_service.dart';

// Randevu alma ekranı
class RandevuScreen extends StatefulWidget {
  // Giriş yapan kullanıcının email bilgisi
  final String currentUserEmail;

  // Arama ekranından gelen hastane bilgisi
  final String? initialHospital;

  // Arama ekranından gelen bölüm bilgisi
  final String? initialBranch;

  // Arama ekranından gelen doktor bilgisi
  final String? initialDoctor;

  const RandevuScreen({
    super.key,

    required this.currentUserEmail,

    this.initialHospital,
    this.initialBranch,
    this.initialDoctor,
  });

  @override
  State<RandevuScreen> createState() => _RandevuScreenState();
}

// Randevu ekranının state sınıfı
class _RandevuScreenState extends State<RandevuScreen> {
  // Seçilen değerleri tutan değişkenler
  String? selectedHospital;
  String? selectedBranch;
  String? selectedDoctor;
  String? selectedTime;

  // Seçilen tarih bilgisi
  DateTime? selectedDate;

  // Randevu iş kuralları için servis nesnesi
  final AppointmentService appointmentService = AppointmentService();

  // Hastane listesi
  final List<String> hospitals = [
    'İstanbul Devlet Hastanesi',
    'Başakşehir Şehir Hastanesi',
    'Medicana Hastanesi',
    'Smart Klinik',
    'Acıbadem Hastanesi',
  ];

  // Bölüm listesi
  final List<String> branches = [
    'Dahiliye',
    'Kardiyoloji',
    'Ortopedi',
    'Dermatoloji',
    'Göz Hastalıkları',
  ];

  // Doktor listesi
  final List<String> doctors = [
    'Dr. Ahmet Yılmaz',
    'Dr. Ayşe Demir',
    'Dr. Mehmet Kaya',
    'Dr. Elif Şahin',
    'Dr. Hasan Çelik',
  ];

  // Saat listesi
  final List<String> times = [
    '09:00',
    '09:15',
    '09:30',
    '09:45',
    '10:00',
    '10:15',
    '10:30',
    '10:45',
    '11:00',
    '11:15',
    '11:30',
    '11:45',
    '13:00',
    '13:15',
    '13:30',
    '13:45',
    '14:00',
    '14:15',
    '14:30',
    '14:45',
    '15:00',
    '15:15',
    '15:30',
    '15:45',
    '16:00',
    '16:15',
    '16:30',
    '16:45',
  ];

  @override
  void initState() {
    super.initState();

    // Arama ekranından veri geldiyse alanları otomatik doldurur
    selectedHospital = widget.initialHospital;
    selectedBranch = widget.initialBranch;
    selectedDoctor = widget.initialDoctor;
  }

  // Randevu kaydetme fonksiyonu
  Future<void> saveAppointment() async {
    final AppointmentCreationResult result = await appointmentService
        .createAppointment(
          userEmail: widget.currentUserEmail,
          hospital: selectedHospital,
          branch: selectedBranch,
          doctor: selectedDoctor,
          date: selectedDate,
          time: selectedTime,
        );

    if (!mounted) {
      return;
    }

    if (!result.isSuccess) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(result.message)));

      return;
    }

    // Başarı dialogu gösterir
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Başarılı'),

          content: Text(result.message),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text('Tamam'),
            ),
          ],
        );
      },
    );

    // Form alanlarını temizler
    setState(() {
      selectedHospital = null;
      selectedBranch = null;
      selectedDoctor = null;
      selectedDate = null;
      selectedTime = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    // Sayfanın ana yapısı
    return Scaffold(
      // Üst başlık alanı
      appBar: AppBar(
        title: const Text('Randevu Al'),
        centerTitle: true,
        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),

      // Sayfa arka planı
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Sayfa içeriği
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          // Ana kart
          child: Container(
            padding: const EdgeInsets.all(20),

            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              borderRadius: BorderRadius.circular(20),

              // Kart gölgesi
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.10),
                  blurRadius: 8,
                ),
              ],
            ),

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                // Açıklama başlığı
                const Text(
                  'Randevu Bilgileri',

                  style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 20),

                // Hastane seçimi
                buildDropdown(
                  title: 'Hastane / Klinik Seçiniz',

                  value: selectedHospital,
                  items: hospitals,

                  onChanged: (value) {
                    setState(() {
                      selectedHospital = value;
                    });
                  },
                ),

                const SizedBox(height: 15),

                // Bölüm seçimi
                buildDropdown(
                  title: 'Bölüm Seçiniz',

                  value: selectedBranch,
                  items: branches,

                  onChanged: (value) {
                    setState(() {
                      selectedBranch = value;
                    });
                  },
                ),

                const SizedBox(height: 15),

                // Doktor seçimi
                buildDropdown(
                  title: 'Doktor Seçiniz',

                  value: selectedDoctor,
                  items: doctors,

                  onChanged: (value) {
                    setState(() {
                      selectedDoctor = value;
                    });
                  },
                ),

                const SizedBox(height: 20),

                // Tarih seçme butonu
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: OutlinedButton.icon(
                    onPressed: () async {
                      // Takvim açılır
                      DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate: DateTime.now(),
                        lastDate: DateTime(2030),
                      );

                      if (!mounted) {
                        return;
                      }

                      // Tarih seçildiyse state güncellenir
                      if (pickedDate != null) {
                        setState(() {
                          selectedDate = pickedDate;
                        });
                      }
                    },

                    icon: const Icon(Icons.calendar_month),

                    label: Text(
                      selectedDate == null
                          ? 'Tarih Seçiniz'
                          : '${selectedDate!.day}.${selectedDate!.month}.${selectedDate!.year}',
                    ),
                  ),
                ),

                const SizedBox(height: 20),

                // Saat başlığı
                const Text(
                  'Saat Seçiniz',

                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 10),

                // Saat seçenekleri
                Wrap(
                  spacing: 10,
                  runSpacing: 10,

                  children: times.map((time) {
                    bool isSelected = selectedTime == time;

                    return ChoiceChip(
                      label: Text(time),
                      selected: isSelected,

                      // Saat seçildiğinde çalışır
                      onSelected: (selected) {
                        setState(() {
                          selectedTime = time;
                        });
                      },
                    );
                  }).toList(),
                ),

                const SizedBox(height: 30),

                // Randevu oluştur butonu
                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    // Gerçek kayıt işlemi çalışır
                    onPressed: saveAppointment,

                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                    ),

                    child: const Text(
                      'Randevuyu Onayla',

                      style: TextStyle(fontSize: 18, color: Colors.white),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // Tekrar eden dropdown yapısını oluşturan özel widget
  Widget buildDropdown({
    required String title,
    required String? value,
    required List<String> items,
    required Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      initialValue: value,

      // Açılan listenin rengi
      dropdownColor: Theme.of(context).cardColor,

      // Yazı rengi
      style: TextStyle(
        color: Theme.of(context).textTheme.bodyMedium?.color,
        fontSize: 16,
      ),

      // Liste yüksekliği
      menuMaxHeight: 250,

      // Dropdown tasarımı
      decoration: InputDecoration(
        labelText: title,

        labelStyle: TextStyle(
          color: Theme.of(context).textTheme.bodyMedium?.color,
        ),

        border: OutlineInputBorder(borderRadius: BorderRadius.circular(15)),
      ),

      // Liste elemanları
      items: items.map((item) {
        return DropdownMenuItem<String>(
          value: item,

          child: Text(
            item,
            style: TextStyle(
              color: Theme.of(context).textTheme.bodyMedium?.color,
            ),
          ),
        );
      }).toList(),

      // Seçim değiştiğinde çalışır
      onChanged: onChanged,
    );
  }
}

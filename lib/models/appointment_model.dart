// Randevu model sınıfı
class AppointmentModel {
  // Randevu id bilgisi
  final int? id;

  // Randevunun ait olduğu kullanıcı email bilgisi
  final String userEmail;

  // Hastane adı
  final String hospital;

  // Bölüm adı
  final String branch;

  // Doktor adı
  final String doctor;

  // Randevu tarihi
  final String date;

  // Randevu saati
  final String time;

  // Constructor
  AppointmentModel({
    this.id,

    required this.userEmail,
    required this.hospital,
    required this.branch,
    required this.doctor,
    required this.date,
    required this.time,
  });

  // Model verisini Map yapısına dönüştürür
  Map<String, dynamic> toMap() {
    return {
      // Randevu id
      'id': id,

      // Kullanıcı email bilgisi
      'userEmail': userEmail,

      // Hastane adı
      'hospital': hospital,

      // Bölüm adı
      'branch': branch,

      // Doktor adı
      'doctor': doctor,

      // Tarih bilgisi
      'date': date,

      // Saat bilgisi
      'time': time,
    };
  }

  // Map verisini AppointmentModel nesnesine dönüştürür
  factory AppointmentModel.fromMap(Map<String, dynamic> map) {
    return AppointmentModel(
      // Randevu id
      id: map['id'],

      // Kullanıcı email bilgisi
      userEmail: map['userEmail'] ?? '',

      // Hastane adı
      hospital: map['hospital'],

      // Bölüm adı
      branch: map['branch'],

      // Doktor adı
      doctor: map['doctor'],

      // Tarih bilgisi
      date: map['date'],

      // Saat bilgisi
      time: map['time'],
    );
  }
}

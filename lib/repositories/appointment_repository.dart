import '../dao/appointment_dao.dart';
import '../models/appointment_model.dart';

// Randevu işlemlerini yöneten repository sınıfı
class AppointmentRepository {
  final AppointmentDao _appointmentDao;

  AppointmentRepository({AppointmentDao? appointmentDao})
    : _appointmentDao = appointmentDao ?? AppointmentDao();

  // Yeni randevu ekleme fonksiyonu
  Future<int> insertAppointment(AppointmentModel appointment) async {
    return await _appointmentDao.insertAppointment(appointment);
  }

  // Tüm randevuları getirir
  Future<List<AppointmentModel>> getAppointments() async {
    return await _appointmentDao.getAppointments();
  }

  // Kullanıcının kendi randevularını getirir
  Future<List<AppointmentModel>> getAppointmentsByUserEmail(
    String userEmail,
  ) async {
    return await _appointmentDao.getAppointmentsByUserEmail(userEmail);
  }

  // Randevu silme fonksiyonu
  Future<int> deleteAppointment(int id) async {
    return await _appointmentDao.deleteAppointment(id);
  }

  // Aynı doktor, tarih ve saat için randevu var mı kontrol eder
  Future<bool> isAppointmentExists({
    required String doctor,
    required String date,
    required String time,
  }) async {
    return await _appointmentDao.isAppointmentExists(
      doctor: doctor,
      date: date,
      time: time,
    );
  }
}

import '../models/appointment_model.dart';
import '../repositories/appointment_repository.dart';

// Randevu iş kurallarını yöneten servis sınıfı
class AppointmentService {
  final AppointmentRepository _appointmentRepository;

  AppointmentService({AppointmentRepository? appointmentRepository})
    : _appointmentRepository = appointmentRepository ?? AppointmentRepository();

  // Randevu oluşturma sonucunu döndürür
  Future<AppointmentCreationResult> createAppointment({
    required String userEmail,
    required String? hospital,
    required String? branch,
    required String? doctor,
    required DateTime? date,
    required String? time,
  }) async {
    if (hospital == null ||
        branch == null ||
        doctor == null ||
        date == null ||
        time == null) {
      return const AppointmentCreationResult.failure(
        'Lütfen tüm alanları doldurun',
      );
    }

    final String formattedDate = formatDate(date);

    final bool isExists = await _appointmentRepository.isAppointmentExists(
      doctor: doctor,
      date: formattedDate,
      time: time,
    );

    if (isExists) {
      return const AppointmentCreationResult.failure(
        'Bu saat için zaten randevu mevcut',
      );
    }

    final AppointmentModel appointment = AppointmentModel(
      userEmail: userEmail,
      hospital: hospital,
      branch: branch,
      doctor: doctor,
      date: formattedDate,
      time: time,
    );

    await _appointmentRepository.insertAppointment(appointment);

    return const AppointmentCreationResult.success(
      'Randevu başarıyla oluşturuldu.',
    );
  }

  // Kullanıcının bugünkü ve gelecek randevularını getirir
  Future<List<AppointmentModel>> getUpcomingAppointmentsByUserEmail(
    String userEmail, {
    int? limit,
    DateTime? now,
  }) async {
    final List<AppointmentModel> appointments = await _appointmentRepository
        .getAppointmentsByUserEmail(userEmail);

    final DateTime referenceDate = now ?? DateTime.now();
    final DateTime today = DateTime(
      referenceDate.year,
      referenceDate.month,
      referenceDate.day,
    );

    final List<AppointmentModel> filteredAppointments = appointments.where((
      appointment,
    ) {
      final DateTime? appointmentDate = _parseDate(appointment.date);

      if (appointmentDate == null) {
        return false;
      }

      return !appointmentDate.isBefore(today);
    }).toList();

    if (limit == null) {
      return filteredAppointments;
    }

    return filteredAppointments.take(limit).toList();
  }

  // Uygulamada kullanılan tarih formatını üretir
  String formatDate(DateTime date) {
    return '${date.day}.${date.month}.${date.year}';
  }

  DateTime? _parseDate(String value) {
    final List<String> parts = value.split('.');

    if (parts.length != 3) {
      return null;
    }

    final int? day = int.tryParse(parts[0]);
    final int? month = int.tryParse(parts[1]);
    final int? year = int.tryParse(parts[2]);

    if (day == null || month == null || year == null) {
      return null;
    }

    return DateTime(year, month, day);
  }
}

class AppointmentCreationResult {
  final bool isSuccess;
  final String message;

  const AppointmentCreationResult._({
    required this.isSuccess,
    required this.message,
  });

  const AppointmentCreationResult.success(String message)
    : this._(isSuccess: true, message: message);

  const AppointmentCreationResult.failure(String message)
    : this._(isSuccess: false, message: message);
}

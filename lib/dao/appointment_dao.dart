import 'package:sqflite/sqflite.dart';

import '../models/appointment_model.dart';
import '../services/database_service.dart';

// Randevu tablosu için veri erişim sınıfı
class AppointmentDao {
  final DatabaseService _databaseService = DatabaseService.instance;

  // Yeni randevu ekler
  Future<int> insertAppointment(AppointmentModel appointment) async {
    final Database db = await _databaseService.database;

    return await db.insert('appointments', appointment.toMap());
  }

  // Tüm randevuları getirir
  Future<List<AppointmentModel>> getAppointments() async {
    final Database db = await _databaseService.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'appointments',
      orderBy: 'id DESC',
    );

    return maps.map(AppointmentModel.fromMap).toList();
  }

  // Kullanıcı email bilgisine göre randevuları getirir
  Future<List<AppointmentModel>> getAppointmentsByUserEmail(
    String userEmail,
  ) async {
    final Database db = await _databaseService.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'appointments',
      where: 'userEmail = ?',
      whereArgs: [userEmail],
      orderBy: 'id DESC',
    );

    return maps.map(AppointmentModel.fromMap).toList();
  }

  // Id bilgisine göre randevu siler
  Future<int> deleteAppointment(int id) async {
    final Database db = await _databaseService.database;

    return await db.delete('appointments', where: 'id = ?', whereArgs: [id]);
  }

  // Aynı doktor, tarih ve saat için randevu kaydı arar
  Future<bool> isAppointmentExists({
    required String doctor,
    required String date,
    required String time,
  }) async {
    final Database db = await _databaseService.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'appointments',
      where: 'doctor = ? AND date = ? AND time = ?',
      whereArgs: [doctor, date, time],
    );

    return maps.isNotEmpty;
  }
}

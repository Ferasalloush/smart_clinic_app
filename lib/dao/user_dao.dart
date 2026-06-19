import 'package:sqflite/sqflite.dart';

import '../models/user_model.dart';
import '../services/database_service.dart';

// Kullanıcı tablosu için veri erişim sınıfı
class UserDao {
  final DatabaseService _databaseService = DatabaseService.instance;

  // Yeni kullanıcı ekler
  Future<int> insertUser(UserModel user) async {
    final Database db = await _databaseService.database;

    return await db.insert('users', user.toMap());
  }

  // Tüm kullanıcıları getirir
  Future<List<UserModel>> getUsers() async {
    final Database db = await _databaseService.database;

    final List<Map<String, dynamic>> maps = await db.query('users');

    return maps.map(UserModel.fromMap).toList();
  }

  // Email ile kullanıcı arar
  Future<UserModel?> getUserByEmail(String email) async {
    final Database db = await _databaseService.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'LOWER(email) = LOWER(?)',
      whereArgs: [email],
    );

    if (maps.isEmpty) {
      return null;
    }

    return UserModel.fromMap(maps.first);
  }

  // Kullanıcı bilgilerini günceller
  Future<int> updateUser(UserModel user) async {
    final Database db = await _databaseService.database;

    return await db.update(
      'users',
      user.toMap(),
      where: 'id = ?',
      whereArgs: [user.id],
    );
  }

  // Email ve şifre ile kullanıcı arar
  Future<UserModel?> loginUser({
    required String email,
    required String password,
  }) async {
    final Database db = await _databaseService.database;

    final List<Map<String, dynamic>> maps = await db.query(
      'users',
      where: 'LOWER(email) = LOWER(?) AND password = ?',
      whereArgs: [email, password],
    );

    if (maps.isEmpty) {
      return null;
    }

    return UserModel.fromMap(maps.first);
  }
}

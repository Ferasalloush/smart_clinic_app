import '../dao/user_dao.dart';
import '../models/user_model.dart';

// Kullanıcı işlemlerini yöneten repository sınıfı
class UserRepository {
  final UserDao _userDao;

  UserRepository({UserDao? userDao}) : _userDao = userDao ?? UserDao();

  // Yeni kullanıcı ekleme fonksiyonu
  Future<int> insertUser(UserModel user) async {
    return await _userDao.insertUser(user);
  }

  // Tüm kullanıcıları getirir
  Future<List<UserModel>> getUsers() async {
    return await _userDao.getUsers();
  }

  // Email ile kullanıcı bulur
  Future<UserModel?> getUserByEmail(String email) async {
    return await _userDao.getUserByEmail(email);
  }

  // Kullanıcı bilgilerini günceller
  Future<int> updateUser(UserModel user) async {
    return await _userDao.updateUser(user);
  }

  // Kullanıcı giriş kontrolü yapar
  Future<UserModel?> loginUser({
    required String email,
    required String password,
  }) async {
    return await _userDao.loginUser(email: email, password: password);
  }
}

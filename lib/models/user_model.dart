// Kullanıcı model sınıfı
class UserModel {
  // Kullanıcı id bilgisi
  final int? id;

  // Kullanıcı adı
  final String name;

  // Kullanıcı email bilgisi
  final String email;

  // Kullanıcı şifresi
  final String password;

  // Kullanıcı telefon numarası
  final String phone;

  // Kullanıcı doğum tarihi
  final String birthDate;

  // Constructor
  UserModel({
    this.id,

    required this.name,
    required this.email,
    required this.password,
    required this.phone,
    required this.birthDate,
  });

  // Model verisini Map yapısına dönüştürür
  Map<String, dynamic> toMap() {
    return {
      // Kullanıcı id
      'id': id,

      // Kullanıcı adı
      'name': name,

      // Kullanıcı email
      'email': email,

      // Kullanıcı şifre
      'password': password,

      // Kullanıcı telefon
      'phone': phone,

      // Kullanıcı doğum tarihi
      'birthDate': birthDate,
    };
  }

  // Map verisini UserModel nesnesine dönüştürür
  factory UserModel.fromMap(Map<String, dynamic> map) {
    return UserModel(
      // Kullanıcı id
      id: map['id'],

      // Kullanıcı adı
      name: map['name'],

      // Kullanıcı email
      email: map['email'],

      // Kullanıcı şifre
      password: map['password'],

      // Kullanıcı telefon
      phone: map['phone'],

      // Kullanıcı doğum tarihi
      birthDate: map['birthDate'],
    );
  }
}

import 'package:path/path.dart';
import 'package:sqflite/sqflite.dart';

// SQLite veritabanı işlemlerini yöneten servis sınıfı
class DatabaseService {
  // Singleton yapı: uygulama içinde tek veritabanı nesnesi kullanılır
  static final DatabaseService instance = DatabaseService._init();

  // Veritabanı nesnesi
  static Database? _database;

  // Private constructor
  DatabaseService._init();

  // Veritabanını döndüren getter
  Future<Database> get database async {
    // Eğer veritabanı daha önce oluşturulduysa onu döndürür
    if (_database != null) return _database!;

    // Veritabanı yoksa yeni veritabanı oluşturur
    _database = await _initDatabase();

    return _database!;
  }

  // Veritabanı dosyasını oluşturur
  Future<Database> _initDatabase() async {
    // Cihazdaki veritabanı klasör yolunu alır
    final databasePath = await getDatabasesPath();

    // Veritabanı dosya yolunu oluşturur
    final path = join(databasePath, 'smart_clinic.db');

    // Veritabanını açar veya oluşturur
    return await openDatabase(
      path,

      // Veritabanı versiyonu artırıldı
      version: 3,

      // İlk oluşturulduğunda tabloları kurar
      onCreate: _createDatabase,

      // Eski veritabanı yeni versiyona yükseltilir
      onUpgrade: _upgradeDatabase,
    );
  }

  // Veritabanı tablolarını oluşturur
  Future<void> _createDatabase(Database db, int version) async {
    // Kullanıcılar tablosu
    await db.execute('''
      CREATE TABLE users (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        email TEXT NOT NULL,
        password TEXT NOT NULL,
        phone TEXT,
        birthDate TEXT
      )
    ''');

    // Doktorlar tablosu
    await db.execute('''
      CREATE TABLE doctors (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        name TEXT NOT NULL,
        branch TEXT NOT NULL,
        hospital TEXT NOT NULL
      )
    ''');

    // Randevular tablosu
    await db.execute('''
      CREATE TABLE appointments (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        userEmail TEXT NOT NULL,
        hospital TEXT NOT NULL,
        branch TEXT NOT NULL,
        doctor TEXT NOT NULL,
        date TEXT NOT NULL,
        time TEXT NOT NULL
      )
    ''');

    // AI analiz tablosu
    await db.execute('''
      CREATE TABLE ai_analysis (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        complaint TEXT NOT NULL,
        result TEXT NOT NULL,
        createdAt TEXT NOT NULL
      )
    ''');

    await _insertDefaultUserIfNeeded(db);
  }

  // Veritabanı güncelleme işlemleri
  Future<void> _upgradeDatabase(
    Database db,
    int oldVersion,
    int newVersion,
  ) async {
    // Version 1'den 2'ye geçerken appointments tablosuna userEmail eklenir
    if (oldVersion < 2) {
      await db.execute(
        "ALTER TABLE appointments ADD COLUMN userEmail TEXT DEFAULT ''",
      );
    }

    if (oldVersion < 3) {
      await _insertDefaultUserIfNeeded(db);
    }
  }

  // Demo ve teslim kontrolü için varsayılan kullanıcıyı ekler
  Future<void> _insertDefaultUserIfNeeded(Database db) async {
    final List<Map<String, dynamic>> existingUsers = await db.query(
      'users',
      where: 'LOWER(email) = LOWER(?)',
      whereArgs: ['Fa1468319@gmail.com'],
      limit: 1,
    );

    if (existingUsers.isNotEmpty) {
      return;
    }

    await db.insert('users', {
      'name': 'FERAS ALLOUSH',
      'email': 'Fa1468319@gmail.com',
      'password': '123456',
      'phone': '541 805 74 67',
      'birthDate': '01.01.2004',
    });
  }

  // Veritabanını kapatır
  Future<void> closeDatabase() async {
    final db = await database;
    await db.close();
  }
}

# Smart Clinic App

Yapay Zeka Destekli Hastane ve Klinik Randevu Sistemi, Flutter ile geliştirilmiş
bir mobil sağlık randevu uygulamasıdır. Uygulama kullanıcı kayıt/giriş işlemleri,
doktor listeleme, randevu oluşturma, kullanıcıya özel randevu görüntüleme, arama,
profil görüntüleme ve şikayet metnine göre bölüm önerisi özelliklerini içerir.

## Özellikler

- Kullanıcı kayıt ve giriş işlemleri
- Doktor, hastane ve bölüm bilgilerini görüntüleme
- Randevu oluşturma ve kullanıcının kendi randevularını listeleme
- Aynı doktor, tarih ve saat için çift randevuyu engelleme
- SQLite ile yerel veri saklama
- Provider ile tema/state yönetimi
- Anahtar kelime temelli AI bölüm önerisi

## Kullanılan Teknolojiler

- Flutter
- Dart
- SQLite / sqflite
- Provider
- Android Studio

## Proje Yapısı

```text
lib/
  main.dart
  models/          Veri modelleri
  dao/             SQLite veri erişim sınıfları
  repositories/    DAO ve uygulama mantığı arasında soyutlama katmanı
  services/        Randevu kuralları, veritabanı ve AI analiz servisleri
  providers/       Tema ve durum yönetimi
  screens/         Kullanıcı arayüzü ekranları
  widgets/         Ortak widget alanı
  data/            Gelecek veri yardımcıları için ayrılmış alan
```

## Çalıştırma

```bash
flutter pub get
flutter run
```

## Not

Bu proje EFC304 Mobil Uygulama Tasarımı ve Geliştirme dersi final projesi
kapsamında hazırlanmıştır.

// Şikayet metnine göre uygun bölümü öneren servis sınıfı
class AiAnalysisService {
  // Kullanıcının şikayetini analiz eder
  String analyzeComplaint(String complaintText) {
    final String complaint = complaintText.toLowerCase().trim();

    if (complaint.isEmpty) {
      return 'Lütfen şikayetinizi yazın';
    }

    if (complaint.contains('baş') || complaint.contains('migren')) {
      return 'Önerilen Bölüm: Nöroloji';
    }

    if (complaint.contains('kalp') || complaint.contains('göğüs')) {
      return 'Önerilen Bölüm: Kardiyoloji';
    }

    if (complaint.contains('ateş') || complaint.contains('halsizlik')) {
      return 'Önerilen Bölüm: Dahiliye';
    }

    if (complaint.contains('göz')) {
      return 'Önerilen Bölüm: Göz Hastalıkları';
    }

    if (complaint.contains('cilt') || complaint.contains('kaşıntı')) {
      return 'Önerilen Bölüm: Dermatoloji';
    }

    return 'Uygun bölüm bulunamadı';
  }
}

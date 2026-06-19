import 'package:flutter/material.dart';

import '../services/ai_analysis_service.dart';

// AI Şikayet Analizi ekranı
class AiScreen extends StatefulWidget {
  // Constructor
  const AiScreen({super.key});

  @override
  State<AiScreen> createState() => _AiScreenState();
}

// AI ekranının state sınıfı
class _AiScreenState extends State<AiScreen> {
  // Kullanıcının şikayetini almak için controller
  final TextEditingController complaintController = TextEditingController();

  // Şikayet analizi için servis nesnesi
  final AiAnalysisService aiAnalysisService = AiAnalysisService();

  // AI sonucu burada tutulur
  String resultText = '';

  // Şikayet analiz fonksiyonu
  void analyzeComplaint() {
    // Ekranı günceller
    setState(() {
      resultText = aiAnalysisService.analyzeComplaint(complaintController.text);
    });
  }

  @override
  void dispose() {
    complaintController.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // Sayfanın ana yapısı
    return Scaffold(
      // Üst başlık alanı
      appBar: AppBar(
        title: const Text('AI Şikayet Analizi'),

        centerTitle: true,

        backgroundColor: Theme.of(context).appBarTheme.backgroundColor,
      ),

      // Sayfa arka plan rengi
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,

      // Sayfa içeriği
      body: Center(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(25),

            // Ana kart alanı
            child: Container(
              width: 500,

              padding: const EdgeInsets.all(25),

              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,

                borderRadius: BorderRadius.circular(20),

                // Kart gölgesi
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.1),

                    blurRadius: 8,
                  ),
                ],
              ),

              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,

                children: [
                  // Robot ikonu
                  const Center(
                    child: Icon(
                      Icons.smart_toy,

                      size: 90,
                      color: Colors.deepPurple,
                    ),
                  ),

                  const SizedBox(height: 20),

                  // Başlık yazısı
                  const Center(
                    child: Text(
                      'Yapay Zeka Şikayet Analizi',

                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  const SizedBox(height: 15),

                  // Açıklama yazısı
                  const Text(
                    'Şikayetinizi yazın ve size uygun bölümü öğrenin.',

                    textAlign: TextAlign.center,

                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),

                  const SizedBox(height: 30),

                  // Şikayet giriş alanı
                  TextField(
                    controller: complaintController,

                    maxLines: 5,

                    decoration: InputDecoration(
                      hintText: 'Örneğin: Baş ağrım ve ateşim var',

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  const SizedBox(height: 25),

                  // Analiz butonu
                  SizedBox(
                    width: double.infinity,
                    height: 55,

                    child: ElevatedButton(
                      // Butona tıklanınca çalışır
                      onPressed: analyzeComplaint,

                      // Buton tasarımı
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                      ),

                      // Buton yazısı
                      child: const Text(
                        'Analiz Yap',

                        style: TextStyle(fontSize: 18, color: Colors.white),
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  // Sonuç alanı
                  if (resultText.isNotEmpty)
                    Container(
                      width: double.infinity,

                      padding: const EdgeInsets.all(20),

                      decoration: BoxDecoration(
                        color: Colors.deepPurple.shade50,

                        borderRadius: BorderRadius.circular(15),
                      ),

                      child: Text(
                        resultText,

                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

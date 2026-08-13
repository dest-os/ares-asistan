import 'dart:convert';
import 'package:http/http.dart' as http;

class AresServis {
  // Google Gemini Yapay Zeka Modelinin Resmi Baglanti Adresi
  static const String _baglantiUrl = 'https://googleapis.com';

  // Ares'in sorulara cevap vermesini saglayan ana fonksiyon
  static Future<String> cevapUret(String kullaniciSorusu, String apiAnahtari) async {
    if (apiAnahtari.isEmpty) {
      return 'Hata: Lutfen Ayarlar ekranindan gecerli bir Google API anahtari ekleyin.';
    }

    try {
      final response = await http.post(
        Uri.parse('$_baglantiUrl?key=$apiAnahtari'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'contents': [
            {
              'parts': [
                {
                  'text': 'Sen bir siberpunk yapay zeka asistansin. Adin ARES. Verilen soruya kisa, net ve akilli cevaplar ver: $kullaniciSorusu'
                }
              ]
            }
          ]
        }),
      );

      if (response.statusCode == 200) {
        final veri = jsonDecode(response.body);
        // Google'dan gelen cevabi ayiklayan gizli kod parcasi
        return veri['candidates'][0]['content']['parts'][0]['text'].toString();
      } else {
        return 'Baglanti Hatasi: Kod ${response.statusCode}. Lutfen API anahtarinizi kontrol edin.';
      }
    } catch (e) {
      return 'Sistem Hatasi: Ares su anda bulut sunucularina baglanamiyor. Hata: $e';
    }
  }
}
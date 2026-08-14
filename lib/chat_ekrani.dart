import 'package:flutter/material.dart';
import 'ayarlar_ekrani.dart';
import 'ares_servis.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:image_picker/image_picker.dart';
import 'dart:io';

class ChatEkrani extends StatefulWidget {
  const ChatEkrani({super.key});

  @override
  State<ChatEkrani> createState() => _ChatEkraniState();
}

class _ChatEkraniState extends State<ChatEkrani> {
  final TextEditingController _yaziKontrolcu = TextEditingController();
  String _kullaniciAdi = 'Kullanici';
  String _apiAnahtari = '';
  bool _yukleniyor_mu = true;
  bool _cevapBekleniyor = false;

  final SpeechToText _sesDinleyici = SpeechToText();
  bool _mikrofonHazir_mi = false;
  bool _suAnDinliyor_mu = false;
  final FlutterTts _seslendirici = FlutterTts();

  final List<Map<String, String>> _mesajlar = [];

  @override
  void initState() {
    super.initState();
    _hafizadanAyarlariOku();
    _sesSisteminiBaslat();
  }

  Future<void> _sesSisteminiBaslat() async {
    bool hazir_mi = await _sesDinleyici.initialize(
      onError: (hata) => print('Ses Hatasi: $hata'),
      onStatus: (durum) => print('Ses Durumu: $durum'),
    );
    setState(() {
      _mikrofonHazir_mi = hazir_mi;
    });
    _seslendirmeAyarlariniYap();
  }

  Future<void> _seslendirmeAyarlariniYap() async {
    await _seslendirici.setLanguage('tr-TR');
    await _seslendirici.setSpeechRate(0.6);
    await _seslendirici.setPitch(1.0);
  }

  Future<void> _aresKonus(String metin) async {
    if (metin.isNotEmpty) {
      await _seslendirici.speak(metin);
    }
  }

  Future<void> _aresDosyaIndir(String mesajMetni) async {
    try {
      String dosyaYolu = '/storage/emulated/0/Download';
      Directory indirilenlerKlasoru = Directory(dosyaYolu);

      if (!await indirilenlerKlasoru.exists()) {
        dosyaYolu = '/storage/emulated/0/Android/data/com.example.ares/files';
      }
      final zaman = DateTime.now().millisecondsSinceEpoch;
      final dosyaadi = '$dosyaYolu/Ares_Belge_$zaman.txt';
      final yeniDosya = File(dosyaadi);

      await yeniDosya.writeAsString(mesajMetni);
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Belge Basariyla Indirildi: Ares_Belge_$zaman.txt'),
            backgroundColor: Colors.green,
            duration: const Duration(seconds: 4),
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Indirme Hatasi: Telefon hafiza izni eksik. $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _kameradanFotoCek() async {
    final secici = ImagePicker();
    final secilenDosya = await secici.pickImage(source: ImageSource.camera);
    if (secilenDosya != null) {}
  }

  Future<void> _galeridenResimSec() async {
    final secici = ImagePicker();
    final secilenDosya = await secici.pickImage(source: ImageSource.gallery);
    if (secilenDosya != null) {}
  }

  void _dinlemeyiBaslat() async {
    if (_mikrofonHazir_mi && !_suAnDinliyor_mu) {
      await _sesDinleyici.listen(
        onResult: (sonuc) {
          setState(() {
            _yaziKontrolcu.text = sonuc.recognizedWords;
          });
        },
      );
      setState(() {
        _suAnDinliyor_mu = true;
      });
    }
  }

  void _dinlemeyiDurdur() async {
    if (_suAnDinliyor_mu) {
      await _sesDinleyici.stop();
      setState(() {
        _suAnDinliyor_mu = false;
      });
    }
  }

  Future<void> _hafizadanAyarlariOku() async {
    final gunluk = await SharedPreferences.getInstance();
    setState(() {
      _kullaniciAdi = gunluk.getString('kullanici_adi') ?? 'Ibrahim';
      _apiAnahtari = gunluk.getString('api_anahtari') ?? '';
      _yukleniyor_mu = false;

      _mesajlar.clear();
      _mesajlar.add({
        'gonderen': 'ares',
        'metin': 'Merhaba $_kullaniciAdi! Ben Ares. Yapay Zeka Konseyi hazir. Bugun senin icin neyi arastirmami istersin?'
      });
    });
  }

  void _mesajGonder() async {
    final metin = _yaziKontrolcu.text.trim();
    if (metin.isEmpty) return;

    _yaziKontrolcu.clear();
    setState(() {
      _mesajlar.add({'gonderen': 'kullanici', 'metin': metin});
      _cevapBekleniyor = true;
    });

    final cevap = await AresServis.cevapUret(metin, _apiAnahtari);

    setState(() {
      _mesajlar.add({'gonderen': 'ares', 'metin': cevap});
      _cevapBekleniyor = false;
    });

    _aresKonus(cevap);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0d0e15),
      appBar: AppBar(
        title: const Text('ARES ASISTAN', style: TextStyle(letterSpacing: 2, fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff131622),
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Colors.blueAccent),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => const AyarlarEkrani()),
              ).then((_) => _hafizadanAyarlariOku());
            },
          ),
        ],
      ),
      body: _yukleniyor_mu
          ? const Center(child: CircularProgressIndicator(color: Colors.blueAccent))
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _mesajlar.length,
                    itemBuilder: (context, index) {
                      final mesaj = _mesajlar[index];
                      final kullaniciMi = mesaj['gonderen'] == 'kullanici';
                      return Align(
                        alignment: kullaniciMi ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          margin: const EdgeInsets.symmetric(vertical: 4),
                          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                          decoration: BoxDecoration(
                            color: kullaniciMi ? Colors.blueAccent : const Color(0xff131622),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Flexible(
                                child: Text(
                                  mesaj['metin'] ?? '',
                                  style: const TextStyle(color: Colors.white),
                                ),
                              ),
                              if (!kullaniciMi) ...[
                                const SizedBox(width: 8),
                                GestureDetector(
                                  onTap: () => _aresDosyaIndir(mesaj['metin'] ?? ''),
                                  child: const Icon(
                                    Icons.file_download,
                                    color: Colors.blueAccent,
                                    size: 18,
                                  ),
                                ),
                              ],
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
                if (_cevapBekleniyor)
                  const Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0),
                    child: CircularProgressIndicator(color: Colors.blueAccent),
                  ),
                Container(
                  padding: const EdgeInsets.all(12),
                  color: const Color(0xff131622),
                  child: Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.add_circle_outline, color: Colors.blueAccent, size: 28),
                        onPressed: () {
                          showModalBottomSheet(
                            context: context,
                            backgroundColor: const Color(0xff131622),
                            shape: const RoundedRectangleBorder(
                              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                            ),
                            builder: (context) {
                              return SafeArea(
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ListTile(
                                      leading: const Icon(Icons.camera_alt, color: Colors.blueAccent),
                                      title: const Text('Fotograf Cek (Kamera)', style: TextStyle(color: Colors.white)),
                                      onTap: () {
                                        Navigator.pop(context);
                                        _kameradanFotoCek();
                                      },
                                    ),
                                    ListTile(
                                      leading: const Icon(Icons.photo_library, color: Colors.blueAccent),
                                      title: const Text('Galeriden Sec (Resim)', style: TextStyle(color: Colors.white)),
                                      onTap: () {
                                        Navigator.pop(context);
                                        _galeridenResimSec();
                                      },
                                    ),
                                  ],
                                ),
                              );
                            },
                          );
                        },
                      ),
                      Expanded(
                        child: TextField(
                          controller: _yaziKontrolcu,
                          style: const TextStyle(color: Colors.white),
                          decoration: InputDecoration(
                            hintText: 'Ares\'e sorun...',
                            hintStyle: const TextStyle(color: Colors.grey),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(25),
                              borderSide: BorderSide.none,
                            ),
                            filled: true,
                            fillColor: const Color(0xff1e2235),
                            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                          ),
                        ),
                      ),
                      IconButton(
                        icon: Icon(
                          _suAnDinliyor_mu ? Icons.mic : Icons.mic_none,
                          color: _suAnDinliyor_mu ? Colors.red : Colors.blueAccent,
                        ),
                        onPressed: _suAnDinliyor_mu ? _dinlemeyiDurdur : _dinlemeyiBaslat,
                      ),
                      IconButton(
                        icon: const Icon(Icons.send, color: Colors.blueAccent),
                        onPressed: _mesajGonder,
                      ),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}

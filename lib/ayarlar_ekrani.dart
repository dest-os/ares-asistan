import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AyarlarEkrani extends StatefulWidget {
  const AyarlarEkrani({super.key});

  @override
  State<AyarlarEkrani> createState() => _AyarlarEkraniState();
}

class _AyarlarEkraniState extends State<AyarlarEkrani> {
  final TextEditingController _isimKontrolcu = TextEditingController();
  final TextEditingController _firmaKontrolcu = TextEditingController();
  final TextEditingController _linkKontrolcu = TextEditingController();
  final TextEditingController _anahtarKontrolcu = TextEditingController();

  @override
  void initState() {
    super.initState();
    _hafizadanBilgileriYukle();
  }

  // Uygulama acildiginda kaydedilen bilgileri kalici hafizadan ceken akilli kod
  Future<void> _hafizadanBilgileriYukle() async {
    final gunluk = await SharedPreferences.getInstance();
    setState(() {
      _isimKontrolcu.text = gunluk.getString('kullanici_adi') ?? '';
      _firmaKontrolcu.text = gunluk.getString('firma_adi') ?? '';
      _linkKontrolcu.text = gunluk.getString('api_linki') ?? '';
      _anahtarKontrolcu.text = gunluk.getString('api_anahtari') ?? '';
    });
  }

  // Bilgileri telefona kalici olarak muhurleyen kod
  Future<void> _bilgileriKaydet() async {
    if (_isimKontrolcu.text.isNotEmpty &&
        _firmaKontrolcu.text.isNotEmpty &&
        _linkKontrolcu.text.isNotEmpty &&
        _anahtarKontrolcu.text.isNotEmpty) {
      
      final gunluk = await SharedPreferences.getInstance();
      await gunluk.setString('kullanici_adi', _isimKontrolcu.text);
      await gunluk.setString('firma_adi', _firmaKontrolcu.text);
      await gunluk.setString('api_linki', _linkKontrolcu.text);
      await gunluk.setString('api_anahtari', _anahtarKontrolcu.text);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Ares Hafizasi ve API Bilgileri Basariyla Kaydedildi!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Lutfen isim dahil tum alanlari doldurun!'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0d0e15),
      appBar: AppBar(
        title: const Text('HAFIZA VE API MERKEZI', style: TextStyle(letterSpacing: 2, fontSize: 16, fontWeight: FontWeight.bold)),
        backgroundColor: const Color(0xff131622),
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Asistan Hafiza Yapilandirmasi',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.blueAccent),
            ),
            const SizedBox(height: 20),
            
            // 1. KUTU: KULLANICI ADI (Ibrahim)
            TextField(
              controller: _isimKontrolcu,
              decoration: InputDecoration(
                labelText: 'Adiniz (Orn: Ibrahim)',
                labelStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xff1e2235),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.person, color: Colors.blueAccent),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 16),

            // 2. KUTU: FIRMA ADI
            TextField(
              controller: _firmaKontrolcu,
              decoration: InputDecoration(
                labelText: 'Yapay Zeka Firmasi (Orn: Google)',
                labelStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xff1e2235),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.business, color: Colors.blueAccent),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 16),

            // 3. KUTU: BAGLANTI LINKI
            TextField(
              controller: _linkKontrolcu,
              decoration: InputDecoration(
                labelText: 'API Baglanti Linki (URL)',
                labelStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xff1e2235),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.link, color: Colors.blueAccent),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 16),

            // 4. KUTU: API ANAHTARI (Sifre)
            TextField(
              controller: _anahtarKontrolcu,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'API Anahtari (Sifre / API Key)',
                labelStyle: const TextStyle(color: Colors.grey),
                filled: true,
                fillColor: const Color(0xff1e2235),
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none),
                prefixIcon: const Icon(Icons.vpn_key, color: Colors.blueAccent),
              ),
              style: const TextStyle(color: Colors.white),
            ),
            const SizedBox(height: 30),

            // HAFIZAYA KAYDET BUTONU
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: _bilgileriKaydet,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blueAccent,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  elevation: 5,
                ),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.save, color: Colors.white),
                    SizedBox(width: 10),
                    Text('Ares Hafizasina Kazila', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
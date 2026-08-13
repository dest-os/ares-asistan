import 'package:flutter/material.dart';
import 'chat_ekrani.dart';

class SecimEkrani extends StatefulWidget {
  const SecimEkrani({super.key});

  @override
  State<SecimEkrani> createState() => _SecimEkraniState();
}

class _SecimEkraniState extends State<SecimEkrani> {
  String _secilenAsistan = 'kadin'; 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff0d0e15), 
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 40.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'ARES SECIMI',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 3,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'AKILLI PROSES ASISTANI',
                style: TextStyle(
                  fontSize: 14,
                  letterSpacing: 2,
                  color: Colors.blueAccent,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 40),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _secilenAsistan = 'kadin';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xff131622),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _secilenAsistan == 'kadin' ? Colors.blueAccent : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/kadin_ares.png',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 100,
                              height: 100,
                              color: Colors.blueAccent.withOpacity(0.1),
                              child: const Icon(Icons.face, color: Colors.blueAccent),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: Cross CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ARES',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1),
                            ),
                            Text(
                              'KADIN',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        _secilenAsistan == 'kadin' ? Icons.check_circle : Icons.radio_button_unchecked,
                        color: _secilenAsistan == 'kadin' ? Colors.blueAccent : Colors.grey,
                        size: 28,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () {
                  setState(() {
                    _secilenAsistan = 'erkek';
                  });
                },
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xff131622),
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(
                      color: _secilenAsistan == 'erkek' ? Colors.blueAccent : Colors.transparent,
                      width: 2,
                    ),
                  ),
                  child: Row(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.asset(
                          'assets/erkek_ares.png',
                          width: 100,
                          height: 100,
                          fit: BoxFit.cover,
                          errorBuilder: (context, error, stackTrace) {
                            return Container(
                              width: 100,
                              height: 100,
                              color: Colors.blueAccent.withOpacity(0.1),
                              child: const Icon(Icons.face_6, color: Colors.blueAccent),
                            );
                          },
                        ),
                      ),
                      const SizedBox(width: 20),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ARES',
                              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold, color: Colors.white, letterSpacing: 1),
                            ),
                            Text(
                              'ERKEK',
                              style: TextStyle(fontSize: 14, color: Colors.grey),
                            ),
                          ],
                        ),
                      ),
                      Icon(
                        _secilenAsistan == 'erkek' ? Icons.check_circle : Icons.radio_button_unchecked,
                        color: _secilenAsistan == 'erkek' ? Colors.blueAccent : Colors.grey,
                        size: 28,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 50),
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const ChatEkrani()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blueAccent,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
                    elevation: 5,
                  ),
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('DEVAM ET ', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white)),
                      Icon(Icons.keyboard_double_arrow_right, color: Colors.white),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'halo.dart';
import 'profil.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      title: 'Profil Saya',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'Profil Peserta'),
    );
  }
}

class MyHomePage extends StatelessWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    final inisial = profilUtama.nama.isNotEmpty
        ? profilUtama.nama[0].toUpperCase()
        : '?';

    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFD6E4FF),
        centerTitle: true,
        elevation: 0,
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CircleAvatar(
                radius: 36,
                backgroundColor: const Color(0xFFCCE7FF),
                child: Text(
                  inisial,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
              ),
              Text(
                profilUtama.nama,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              Text(
                '${profilUtama.programStudi} / Semester ${profilUtama.semester}',
              ),
              Text(
                buatSapaan(profilUtama.nama.split(' ').first),
                style: const TextStyle(
                  fontSize: 18, 
                  color: Color(0xFF1A73E8)
                  ),
              ),
              Text(
                profilUtama.minat.join(' dan '),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

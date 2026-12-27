import 'halo.dart';

class Profil {
  final String nama;
  final String programStudi;
  final int semester;
  final List<String> minat;

  const Profil({
    required this.nama,
    required this.programStudi,
    required this.semester,
    required this.minat,
  });

  String sapa() => buatSapaan(nama.split(' ').first);
}

const profilUtama = Profil(
  nama: 'Pranata Junjung Megasaputra',
  programStudi: 'Informatika',
  semester: 1,
  minat: ['Mobile', 'UI/UX'],
);

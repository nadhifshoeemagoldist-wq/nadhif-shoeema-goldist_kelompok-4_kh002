import 'package:flutter/material.dart';
import 'profile_card.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // Digit terakhir NIM 20240801085 = 5 (ganjil) -> pastel hijau/toska
    return MaterialApp(
      title: 'Tugas Layout Flutter',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.tealAccent[100],
        useMaterial3: true,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    const String nim = '20240801085';

    // Skor = (2 digit terakhir NIM) + 50
    final int skor = int.parse(nim.substring(nim.length - 2)) + 50;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Kartu Praktikan'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
        centerTitle: true,
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ProfileCard(
            nama: 'Nadhif Shoeema Goldist',
            nim: nim,
            hobi: 'Coding & Gaming',
            skorAktivitas: skor,
          ),
        ],
      ),
    );
  }
}

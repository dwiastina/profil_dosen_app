// lib/main.dart

import 'package:flutter/material.dart';
import 'screens/list_dosen_screen.dart';

void main() {
  runApp(const ProfilDosenApp());
}

class ProfilDosenApp extends StatelessWidget {
  const ProfilDosenApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profil Dosen App',
      theme: ThemeData(
        primarySwatch: Colors.indigo,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      // Halaman awal adalah daftar dosen
      home: const ListDosenScreen(),
    );
  }
}

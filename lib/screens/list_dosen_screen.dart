// lib/screens/list_dosen_screen.dart

import 'package:flutter/material.dart';
import '../models/dosen.dart';
import 'detail_dosen_screen.dart'; // Import halaman detail

class ListDosenScreen extends StatelessWidget {
  const ListDosenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Profil Dosen'),
        backgroundColor: Colors.indigo, // Warna dasar
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: daftarDosen.length,
        itemBuilder: (context, index) {
          final dosen = daftarDosen[index];

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
            child: ListTile(
              // Foto Dosen (Pastikan aset sudah didaftarkan di pubspec.yaml)
              leading: CircleAvatar(
                radius: 30,
                backgroundImage: AssetImage(dosen.fotoUrl),
              ),

              title: Text(
                dosen.nama,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
              subtitle: Text(
                'NIP: ${dosen.nip}\nKeahlian: ${dosen.bidangKeahlian}',
                style: const TextStyle(fontSize: 12),
              ),
              isThreeLine: true, // Memastikan subtitle punya ruang
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),

              // NAVIGASI KE HALAMAN DETAIL
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    // Mengirim objek dosen yang dipilih ke halaman detail
                    builder: (context) => DetailDosenScreen(dosen: dosen),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

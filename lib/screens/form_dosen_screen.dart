// lib/screens/form_dosen_screen.dart

import 'package:flutter/material.dart';

class FormDosenScreen extends StatelessWidget {
  const FormDosenScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Dosen Baru'),
        backgroundColor: Theme.of(context).colorScheme.tertiaryContainer,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Contoh field input (Ganti dengan kebutuhan data dosen)
            const TextField(
              decoration: InputDecoration(
                labelText: 'Nama Lengkap',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),
            const TextField(
              decoration: InputDecoration(
                labelText: 'NIP ',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 30),

            // Tombol Simpan
            ElevatedButton.icon(
              onPressed: () {
                // Di sini nanti Anda akan memproses data dan kembali ke ListDosenScreen
                Navigator.pop(context); // Kembali ke halaman sebelumnya
              },
              icon: const Icon(Icons.save),
              label: const Text('SIMPAN DATA DOSEN'),
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(
                  double.infinity,
                  50,
                ), // Membuat tombol responsif lebar
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// lib/screens/detail_dosen_screen.dart

import 'package:flutter/material.dart';
import '../models/dosen.dart';

class DetailDosenScreen extends StatelessWidget {
  final Dosen dosen; // Menerima objek Dosen

  const DetailDosenScreen({required this.dosen, super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Profil Dosen'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            // Foto Profil Besar
            CircleAvatar(
              radius: 60,
              backgroundImage: AssetImage(dosen.fotoUrl),
            ),
            const SizedBox(height: 15),

            // Nama Lengkap
            Text(
              dosen.nama,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),

            // Bidang Keahlian
            Text(
              '(${dosen.bidangKeahlian})',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.indigo.shade700),
            ),

            const Divider(height: 30, thickness: 1),

            // Detail Kontak dan NIP (Menggunakan List atau Column)
            _buildDetailRow(icon: Icons.badge, label: 'NIP', value: dosen.nip),

            _buildDetailRow(
              icon: Icons.school,
              label: 'Bidang Keahlian',
              value: dosen.bidangKeahlian,
            ),

            const SizedBox(height: 50),

            // Tombol kembali (Navigator.pop)
            ElevatedButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali ke Daftar'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo.shade600,
                foregroundColor: Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk menampilkan baris detail
  Widget _buildDetailRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: Colors.indigo, size: 24),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: const TextStyle(fontSize: 14, color: Colors.grey),
                ),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

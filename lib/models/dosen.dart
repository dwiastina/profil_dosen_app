// lib/models/dosen.dart

class Dosen {
  final int id;
  final String nama;
  final String nip;
  final String status;
  final String bidangKeahlian;
  final String fotoUrl;

  const Dosen({
    required this.id,
    required this.nama,
    required this.nip,
    required this.status,
    required this.bidangKeahlian,
    required this.fotoUrl,
  });
}

// Data dummy untuk contoh
const List<Dosen> daftarDosen = [
  Dosen(
    id: 1,
    nama: 'Fatima Felawati, S.Kom.,M.Kom',
    nip: '199305112025052004',
    status: 'Dosen Tetap PNS',
    bidangKeahlian: 'Testing dan Implementasi',
    fotoUrl: 'assets/dosen/dosen2.png',
  ),
  Dosen(
    id: 2,
    nama: 'AHMAD NASUKHA,S.Hum., M.S.I',
    nip: '198807222022031001',
    status: 'Dosen Tetap PNS',
    bidangKeahlian: 'Pemrograman Mobile',
    fotoUrl: 'assets/dosen/dosenp.png',
  ),
  Dosen(
    id: 3,
    nama: 'Wahyu Anggoro, M.Kom.',
    nip: '1571082309960021',
    status: 'Dosen Luar Biasa',
    bidangKeahlian: 'Manajemen Resiko',
    fotoUrl: 'assets/dosen/dosen1.png',
  ),
  Dosen(
    id: 4,
    nama: 'POL METRA, M.Kom.',
    nip: '19910615010122045',
    status: 'Dosen Luar Biasa',
    bidangKeahlian: 'Multimedia',
    fotoUrl: 'assets/dosen/dosen4.png',
  ),
  Dosen(
    id: 5,
    nama: 'DILA NURLAILA, M.Kom.',
    nip: '1571015201960020',
    status: 'Dosen Luar Biasa',
    bidangKeahlian: 'Rekayasa Perangkat Lunak',
    fotoUrl: 'assets/dosen/dosen3.png',
  ),
  Dosen(
    id: 6,
    nama: 'M.YUSUF,M.Kom., M.S.I',
    nip: '198802142023211026',
    status: 'Dosen Tetap PNS',
    bidangKeahlian: 'Technophreneurship',
    fotoUrl: 'assets/dosen/dosen5.png',
  ),
];

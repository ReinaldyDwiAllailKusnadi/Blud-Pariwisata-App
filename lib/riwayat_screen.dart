import 'package:flutter/material.dart';

class RiwayatScreen extends StatelessWidget {
  const RiwayatScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data dummy untuk riwayat pengajuan. Nanti bisa diganti dengan data dari API.
    final List<Map<String, String>> riwayatList = [
      {
        'kegiatan': 'Pameran Fotografi Purwokerto',
        'lokasi': 'Menara Teratai',
        'tanggal': '15 Okt 2025 - 16 Okt 2025',
        'status': 'Disetujui', // Status bisa: Disetujui, Ditolak, Menunggu
      },
      {
        'kegiatan': 'Bazar Kuliner & UMKM',
        'lokasi': 'Madhang Maning Park',
        'tanggal': '20 Sep 2025',
        'status': 'Ditolak',
      },
      {
        'kegiatan': 'Workshop Lingkungan Hidup',
        'lokasi': 'Kolam Retensi Purwokerto',
        'tanggal': '05 Sep 2025',
        'status': 'Selesai', // Status bisa juga Selesai
      },
       {
        'kegiatan': 'Festival Musik Akustik',
        'lokasi': 'Taman Mas Kemambang',
        'tanggal': '30 Nov 2025',
        'status': 'Menunggu',
      },
    ];

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Riwayat Pengajuan Sewa', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: riwayatList.length,
        itemBuilder: (context, index) {
          final riwayat = riwayatList[index];
          return _buildRiwayatCard(
            kegiatan: riwayat['kegiatan']!,
            lokasi: riwayat['lokasi']!,
            tanggal: riwayat['tanggal']!,
            status: riwayat['status']!,
          );
        },
      ),
    );
  }

  // Widget untuk menentukan warna status
  Color _getStatusColor(String status) {
    switch (status) {
      case 'Disetujui':
        return Colors.green;
      case 'Ditolak':
        return Colors.red;
      case 'Menunggu':
        return Colors.orange;
      case 'Selesai':
        return Colors.grey;
      default:
        return Colors.black;
    }
  }

  // Widget untuk membuat setiap kartu riwayat
  Widget _buildRiwayatCard({
    required String kegiatan,
    required String lokasi,
    required String tanggal,
    required String status,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16.0),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Baris atas: Nama Kegiatan dan Status
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    kegiatan,
                    style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: _getStatusColor(status).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    status,
                    style: TextStyle(
                      color: _getStatusColor(status),
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),
            const Divider(height: 24),
            // Informasi detail: Lokasi dan Tanggal
            _buildInfoRow(icon: Icons.location_on_outlined, text: lokasi),
            const SizedBox(height: 8),
            _buildInfoRow(icon: Icons.calendar_today_outlined, text: tanggal),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk baris info
  Widget _buildInfoRow({required IconData icon, required String text}) {
    return Row(
      children: [
        Icon(icon, color: Colors.grey.shade600, size: 18),
        const SizedBox(width: 8),
        Text(text, style: TextStyle(color: Colors.grey.shade700, fontSize: 14)),
      ],
    );
  }
}
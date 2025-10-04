import 'package:flutter/material.dart';
import 'booking_form_screen.dart';
import 'models/event_model.dart';
import 'detail_jadwal_screen.dart';
import 'data/dummy_data.dart';       // <-- TAMBAHKAN IMPOR INI

class JadwalScreen extends StatelessWidget {
  const JadwalScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // --- DATA DIAMBIL DARI SUMBER YANG SAMA ---
    final List<Event> jadwalTerisi = DummyData.jadwalTerisi;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 1,
        title: const Text('Jadwal & Sewa Lokasi',
            style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Jadwal Terisi',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  jadwalTerisi.isEmpty
                      ? const Center(
                          child: Padding(
                              padding: EdgeInsets.all(20.0),
                              child: Text('Belum ada jadwal terisi.')))
                      : Column(
                          children: jadwalTerisi
                              .map((event) => _buildEventCard(context, event))
                              .toList()),
                  const Divider(height: 40),
                  const Text('Aturan & Alur Penyewaan',
                      style:
                          TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 16),
                  _buildRulePoint('1',
                      'Login atau register terlebih dahulu untuk memulai proses sewa.'),
                  _buildRulePoint('2',
                      'Pilih lokasi yang diinginkan dan cek ketersediaan jadwal pada kalender event.'),
                  _buildRulePoint('3',
                      'Siapkan dokumen seperti KTP dan Surat Keterangan Kegiatan.'),
                  _buildRulePoint('4',
                      'Klik tombol "Sewa Sekarang!" untuk mengisi formulir penyewaan secara online.'),
                  _buildRulePoint('5',
                      'Setelah mengirim form, lakukan konfirmasi ke kontak resmi BLUD Pariwisata.'),
                  const SizedBox(height: 30),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                            context,
                            MaterialPageRoute(
                                builder: (context) =>
                                    const BookingFormScreen()));
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.blue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12)),
                        elevation: 5,
                      ),
                      child: const Text('SEWA SEKARANG!',
                          style: TextStyle(
                              fontSize: 18, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget kartu diubah untuk menerima objek Event
  Widget _buildEventCard(BuildContext context, Event event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      elevation: 0,
      color: Colors.blue.shade50,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: Colors.blue.shade100)
      ),
      child: ListTile(
        leading: const Icon(Icons.calendar_month, color: Colors.blue),
        title: Text(event.kegiatan, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${event.lokasi} - ${event.tanggal}'),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => DetailJadwalScreen(event: event)),
          );
        },
      ),
    );
  }



  // Widget untuk setiap poin aturan
  Widget _buildRulePoint(String number, String text) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CircleAvatar(
            radius: 12,
            backgroundColor: Colors.blue.shade100,
            child: Text(
              number,
              style: const TextStyle(
                  fontWeight: FontWeight.bold, color: Colors.blue),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 15, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';
import 'models/destinasi_model.dart'; // Impor model
import 'detail_wisata_screen.dart'; // Impor halaman detail

class ObjekWisataScreen extends StatelessWidget {
  const ObjekWisataScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Data destinasi wisata sekarang menggunakan class Destinasi
    final List<Destinasi> listDestinasi = [
      Destinasi(
          nama: 'Menara Teratai',
          deskripsi: 'Landmark terbaru Purwokerto dengan panorama 360° kota.',
          deskripsiLengkap:
              'Menara Teratai adalah ikon terbaru kebanggaan warga Banyumas yang menjulang di pusat kota Purwokerto. Dengan ketinggian 117 meter, menara ini menawarkan pemandangan 360 derajat yang memukau, meliputi seluruh penjuru kota hingga gagahnya Gunung Slamet. Di puncak menara, terdapat jembatan kaca yang memacu adrenalin bagi para pengunjung yang ingin menguji keberanian.',
          lokasi: 'Purwokerto',
          imageUrl: 'assets/images/menara_teratai.jpg'),
      Destinasi(
          nama: 'Taman Mas Kemambang',
          deskripsi: 'Taman apung di pusat kota yang asri dan penuh kuliner.',
          deskripsiLengkap:
              'Taman Mas Kemambang adalah sebuah oase di tengah hiruk pikuk kota Purwokerto. Konsep taman apungnya yang unik, dikelilingi oleh danau buatan, menciptakan suasana yang sejuk dan menenangkan. Tempat ini menjadi favorit keluarga untuk bersantai sore hari, menikmati aneka jajanan, atau sekadar memberi makan ikan.',
          lokasi: 'Purwokerto',
          imageUrl: 'assets/images/mas_kemambang.png'),
      Destinasi(
          nama: 'Madhang Maning Park',
          deskripsi: 'Pusat kuliner UMKM dengan nuansa terbuka dan ramah keluarga.',
          deskripsiLengkap:
              'Madhang Maning Park adalah surga bagi para pecinta kuliner. Berlokasi strategis, taman kuliner ini menampung puluhan UMKM yang menyajikan beragam hidangan khas Banyumas hingga makanan kekinian. Dengan konsep ruang terbuka yang luas, tempat ini sangat cocok untuk berkumpul bersama teman dan keluarga.',
          lokasi: 'Purwokerto',
          imageUrl: 'assets/images/madhang_maning.jpg'),
      // Tambahkan destinasi lain di sini dengan format yang sama
    ];

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 1,
        title: const Text(
          'Objek Wisata Banyumas',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16.0),
        itemCount: listDestinasi.length,
        itemBuilder: (context, index) {
          final destinasi = listDestinasi[index];
          // Mengirim seluruh objek destinasi ke widget card
          return _buildWisataCard(context, destinasi);
        },
      ),
    );
  }

  // Widget helper diubah untuk menerima satu objek Destinasi
  Widget _buildWisataCard(BuildContext context, Destinasi destinasi) {
    return Card(
      margin: const EdgeInsets.only(bottom: 20.0),
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15.0),
      ),
      elevation: 5,
      child: InkWell(
        onTap: () {
          // Navigasi ke halaman detail saat kartu ditekan
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => DetailWisataScreen(destinasi: destinasi),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 180,
              width: double.infinity,
              child: Image.asset(
                destinasi.imageUrl, // Mengambil path gambar dari objek destinasi
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(child: Icon(Icons.broken_image, size: 40, color: Colors.grey));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    destinasi.nama, // Mengambil nama dari objek destinasi
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    destinasi.deskripsi, // Mengambil deskripsi dari objek destinasi
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Icon(Icons.location_on_outlined, color: Colors.grey[700], size: 16),
                      const SizedBox(width: 4),
                      Text(
                        destinasi.lokasi, // Mengambil lokasi dari objek destinasi
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[700],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
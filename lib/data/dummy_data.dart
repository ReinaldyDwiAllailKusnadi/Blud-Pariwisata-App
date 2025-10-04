// lib/data/dummy_data.dart

import '../models/event_model.dart'; // Pastikan path ini benar

class DummyData {
  static final List<Event> jadwalTerisi = [
    Event(
      kegiatan: 'Pameran Fotografi Purwokerto',
      lokasi: 'Menara Teratai',
      tanggal: '15 Okt 2025',
      deskripsiLengkap:
          'Sebuah pameran yang menampilkan karya-karya terbaik dari fotografer lokal Banyumas dengan tema "Sudut Kota Purwokerto". Acara ini terbuka untuk umum dan tidak dipungut biaya.',
      imageUrl:
          'assets/images/banner_sewa.jpg', // Ganti dengan gambar yang sesuai
    ),
    Event(
      kegiatan: 'Bazar Kuliner & UMKM',
      lokasi: 'Madhang Maning Park',
      tanggal: '20 Okt 2025',
      deskripsiLengkap:
          'Nikmati beragam sajian kuliner khas dan produk UMKM unggulan dalam acara bazar tahunan. Dimeriahkan oleh pertunjukan musik dan aneka lomba.',
      imageUrl:
          'assets/images/madhang_maning.jpg', // Ganti dengan gambar yang sesuai
    ),
    Event(
      kegiatan: 'Workshop Lingkungan Hidup',
      lokasi: 'Kolam Retensi',
      tanggal: '22 Okt 2025',
      deskripsiLengkap:
          'Workshop interaktif tentang pengelolaan sampah dan penghijauan perkotaan. Peserta akan diajak untuk praktik membuat kompos dan menanam pohon.',
      imageUrl:
          'assets/images/kolam_retensi.jpg', // Ganti dengan gambar yang sesuai
    ),
    Event(
      kegiatan: 'Festival Musik Akustik',
      lokasi: 'Taman Mas Kemambang',
      tanggal: '25 Okt 2025',
      deskripsiLengkap: 'Menampilkan musisi-musisi lokal dengan suasana santai di tepi danau Mas Kemambang.',
      imageUrl: 'assets/images/mas_kemambang.png',
    ),
    Event(
      kegiatan: 'Pernikahan Budi & Ani',
      lokasi: 'Menara Teratai',
      tanggal: '28 Okt 2025',
      deskripsiLengkap: 'Acara pernikahan privat oleh Budi dan Ani.',
      imageUrl: 'assets/images/menara_teratai.jpg',
    ),
  ];
}
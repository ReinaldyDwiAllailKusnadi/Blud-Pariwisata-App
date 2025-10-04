// lib/models/event_model.dart

class Event {
  final String kegiatan;
  final String lokasi;
  final String tanggal;
  final String deskripsiLengkap;
  final String imageUrl;

  Event({
    required this.kegiatan,
    required this.lokasi,
    required this.tanggal,
    required this.deskripsiLengkap,
    required this.imageUrl,
  });
}
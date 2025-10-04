import 'package:flutter/material.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  // Variabel untuk menyimpan nilai dropdown
  String? _selectedLokasi;
  final List<String> _lokasiOptions = [
    'Menara Teratai',
    'Taman Mas Kemambang',
    'Madhang Maning Park',
    'Kolam Retensi Purwokerto',
    'Kawasan Indraprana'
  ];

  // Controller untuk field tanggal
  final TextEditingController _tanggalMulaiController = TextEditingController();
  final TextEditingController _tanggalSelesaiController = TextEditingController();

  @override
  void dispose() {
    _tanggalMulaiController.dispose();
    _tanggalSelesaiController.dispose();
    super.dispose();
  }

  // Fungsi untuk menampilkan date picker
  Future<void> _selectDate(BuildContext context, TextEditingController controller) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime(2030),
    );
    if (picked != null) {
      setState(() {
        // Format tanggal menjadi dd-MM-yyyy
        controller.text = "${picked.day.toString().padLeft(2, '0')}-${picked.month.toString().padLeft(2, '0')}-${picked.year}";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text('Formulir Pengajuan Sewa', style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildTextField(label: 'Nama Pengusul'),
            _buildTextField(label: 'Nomor Handphone Pengusul', keyboardType: TextInputType.phone),
            _buildTextField(label: 'Asal Instansi'),
            _buildTextField(label: 'Alamat Instansi', maxLines: 3),

            // Dropdown untuk Lokasi
            _buildDropdown(),

            _buildTextField(label: 'Nama Kegiatan'),
            
            // Field Tanggal
            _buildDateField(label: 'Tanggal Mulai', controller: _tanggalMulaiController),
            _buildDateField(label: 'Tanggal Selesai', controller: _tanggalSelesaiController),

            const SizedBox(height: 24),
            const Text("Unggah Dokumen", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),

            // File Upload
            _buildFileUploadField(label: 'File Proposal'),
            _buildFileUploadField(label: 'KTP *'),
            _buildFileUploadField(label: 'Surat Pengajuan'),
            _buildFileUploadField(label: 'Surat Kegiatan / Rundown Kegiatan'),
            
            const SizedBox(height: 16),
            _buildWarningText('Dokumen yang diunggah harus berformat PDF.'),
            _buildWarningText('Dokumen maksimal ukuran 5MB.'),
            
            const SizedBox(height: 32),

            // Tombol Aksi
            _buildActionButtons(),
          ],
        ),
      ),
    );
  }

  // --- WIDGET HELPER ---

  Widget _buildTextField({required String label, TextInputType? keyboardType, int maxLines = 1}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextFormField(
            keyboardType: keyboardType,
            maxLines: maxLines,
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdown() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Lokasi', style: TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          DropdownButtonFormField<String>(
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            ),
            hint: const Text('-- PILIH LOKASI --'),
            value: _selectedLokasi,
            items: _lokasiOptions.map((String value) {
              return DropdownMenuItem<String>(
                value: value,
                child: Text(value),
              );
            }).toList(),
            onChanged: (newValue) {
              setState(() {
                _selectedLokasi = newValue;
              });
            },
          ),
        ],
      ),
    );
  }
  
  Widget _buildDateField({required String label, required TextEditingController controller}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600)),
          const SizedBox(height: 8),
          TextFormField(
            controller: controller,
            readOnly: true,
            onTap: () => _selectDate(context, controller),
            decoration: InputDecoration(
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
              contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              suffixIcon: const Icon(Icons.calendar_today),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFileUploadField({required String label}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label),
          OutlinedButton.icon(
            onPressed: () {
              // TODO: Implement file picking logic using a package like 'file_picker'
            },
            icon: const Icon(Icons.upload_file, size: 20),
            label: const Text('Pilih File'),
          ),
        ],
      ),
    );
  }

  Widget _buildWarningText(String text) {
    return Padding(
      padding: const EdgeInsets.only(top: 4.0),
      child: Row(
        children: [
          const Icon(Icons.warning_amber_rounded, color: Colors.orange, size: 18),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }

  Widget _buildActionButtons() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(), // Kembali ke halaman sebelumnya
          child: const Text('Batal'),
        ),
        const SizedBox(width: 8),
        ElevatedButton(
          onPressed: () {
            // TODO: Implement save logic (form validation, data submission)
          },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          ),
          child: const Text('Simpan'),
        ),
      ],
    );
  }
}
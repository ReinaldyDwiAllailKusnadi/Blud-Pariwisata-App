import 'login_screen.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: const Text(
          'Profil',
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
        child: Column(
          children: [
            // -- Bagian Foto Profil --
            const CircleAvatar(
              radius: 50,
              backgroundImage: AssetImage('assets/images/admin.png'),
            ),
            TextButton(
              onPressed: () {},
              child: const Text(
                'Ubah Foto Profil',
                style: TextStyle(color: Colors.blue),
              ),
            ),
            const Divider(height: 40),

            // -- Informasi Profil --
            _buildSectionTitle('Informasi Profil'),
            _buildInfoRow('Nama', 'Admin BLUD'),
            _buildInfoRow('Nama Pengguna', 'admin_pariwisata'),
            const Divider(height: 40),

            // -- Informasi Pribadi --
            _buildSectionTitle('Informasi Pribadi'),
            _buildInfoRow('ID Pengguna', 'ADM001', hasCopyIcon: true),
            _buildInfoRow('Email', 'admin@banyumas.go.id'),
            _buildInfoRow('Nomor Telepon', '(0281) 777-1234'),
            _buildInfoRow('Jenis Kelamin', 'Tidak Ditentukan'),
            _buildInfoRow('Tanggal Lahir', '-'),
            const SizedBox(height: 40),

            // -- Tombol Tutup Akun --
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  // Panggil fungsi dialog yang sudah kita buat
                  _showLogoutConfirmationDialog(context);
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: Colors.red,
                  side: const BorderSide(color: Colors.red),
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Keluar Akun'),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget helper untuk judul section
  Widget _buildSectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 16.0),
        child: Text(
          title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  // Widget helper untuk baris informasi
  Widget _buildInfoRow(String title, String value, {bool hasCopyIcon = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(title, style: const TextStyle(color: Colors.grey, fontSize: 16)),
          Row(
            children: [
              Text(value, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w500)),
              const SizedBox(width: 8),
              if (hasCopyIcon)
                const Icon(Icons.copy, size: 18, color: Colors.grey)
              else
                const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            ],
          ),
        ],
      ),
    );
  }

  // Fungsi untuk menampilkan dialog konfirmasi logout
  void _showLogoutConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
          title: const Text(
            'Konfirmasi Keluar',
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          content: const Text('Sesi Anda akan berakhir. Apakah Anda yakin ingin keluar?'),
          actions: <Widget>[
            // Tombol Batal
            TextButton(
              child: const Text('Batal', style: TextStyle(color: Colors.grey)),
              onPressed: () {
                // Tutup dialog saat tombol ini ditekan
                Navigator.of(context).pop();
              },
            ),
            // Tombol Keluar
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              child: const Text('Keluar'),
              onPressed: () {
              // TODO: Tambahkan logika untuk keluar akun di sini (misal: hapus token, dll)
              
              // Perintah ini akan membuka LoginScreen dan menghapus semua halaman sebelumnya
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (context) => const LoginScreen()),
                (Route<dynamic> route) => false, // Predikat ini memastikan semua rute dihapus
              );
            },
            ),
          ],
        );
      },
    );
  }
}
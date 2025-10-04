import 'package:flutter/material.dart';
import 'home_screen.dart'; // <-- TAMBAHKAN BARIS INI


class SuccessScreen extends StatelessWidget {
  const SuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Membuat tombol jadi lebar
            children: [
              // Memberi jarak dari atas agar konten lebih di tengah layar
              SizedBox(height: MediaQuery.of(context).size.height * 0.2),

              // 1. Ikon Centang
              const Icon(
                Icons.check_circle,
                color: Color(0xFF4CAF50), // Warna hijau
                size: 100,
              ),
              const SizedBox(height: 32),

              // 2. Teks Judul
              const Text(
                'Your account successfully created!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // 3. Teks Deskripsi
              const Text(
                'Welcome to Your Ultimate Shopping Destination: Your Account is Created, Unleash the Joy of Seamless Online Shopping!',
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.black54,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 40),

              // 4. Tombol "Continue"
              ElevatedButton(
                onPressed: () {
                  // Navigasi ke HomeScreen dan hapus semua halaman sebelumnya
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                    (Route<dynamic> route) => false,
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Continue'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
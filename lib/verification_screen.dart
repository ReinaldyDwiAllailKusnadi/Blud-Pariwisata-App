import 'package:flutter/material.dart';
import 'success_screen.dart'; // <-- TAMBAHKAN BARIS INI


class VerificationScreen extends StatelessWidget {
  const VerificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // AppBar ini hanya untuk menampilkan tombol 'X' di pojok kanan atas
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        automaticallyImplyLeading: false, // Menghilangkan tombol back standar
        actions: [
          IconButton(
            onPressed: () {
              // TODO: Arahkan ke halaman login atau tutup alur
            },
            icon: const Icon(Icons.close, color: Colors.black),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch, // Membuat tombol jadi lebar
            children: [
              // 1. Gambar Ilustrasi
              // PASTIKAN Anda sudah menambahkan gambar ini di folder assets
              Image.asset(
                'assets/images/verify_email.png', // <-- Ganti dengan nama file gambar Anda
                height: 220,
              ),
              const SizedBox(height: 40),

              // 2. Teks Judul
              const Text(
                'Verify your email address!',
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // 3. Teks Deskripsi
              const Text(
                'Congratulations! Your Account Awaits: Verify Your Email to Start Shopping and Experience a World of Unrivaled Deals and Personalized Offers.',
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
                  // Perintah untuk pindah ke halaman sukses
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SuccessScreen()),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue, // Warna biru
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                child: const Text('Continue'),
              ),
              const SizedBox(height: 16),

              // 5. Tombol "Resend Email"
              TextButton(
                onPressed: () {},
                child: const Text(
                  'Resend Email',
                  style: TextStyle(color: Colors.black54),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
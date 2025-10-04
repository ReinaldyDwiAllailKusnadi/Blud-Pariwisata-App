import 'dart:async'; // Penting untuk fungsi timer
import 'package:flutter/material.dart';
import 'verification_screen.dart'; // Impor halaman verifikasi yang baru dibuat

class ProcessingScreen extends StatefulWidget {
  const ProcessingScreen({super.key});

  @override
  State<ProcessingScreen> createState() => _ProcessingScreenState();
}

class _ProcessingScreenState extends State<ProcessingScreen> {
  @override
  void initState() {
    super.initState();
    startTimer();
  }

  void startTimer() {
    // Timer akan berjalan selama 3 detik
    Timer(const Duration(seconds: 3), () {
      // Setelah 3 detik, pindah ke halaman verifikasi
      // Pastikan widget masih ada di tree sebelum navigasi
      if (mounted) {
        // Menggunakan pushReplacement agar pengguna tidak bisa kembali ke halaman loading
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const VerificationScreen()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // Tampilan UI-nya tetap sama seperti sebelumnya
    return const Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(
              color: Colors.blue,
            ),
            SizedBox(height: 24),
            Text(
              'We are processing your information...',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 16,
                color: Colors.black54,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
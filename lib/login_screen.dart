import 'package:flutter/material.dart';
import 'signup_screen.dart'; // <-- TAMBAHKAN BARIS INI
import 'email_login_screen.dart'; // <-- TAMBAHKAN BARIS INI


class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 1. GANTI GAMBAR DI SINI
                Image.asset(
                  'assets/images/blud_logo.png', // <-- Pastikan nama file ini sesuai
                  height: 150, // Sesuaikan ukurannya jika perlu
                ),
                const SizedBox(height: 40),

                // 2. GANTI TEKS JUDUL DI SINI
                const Text(
                  'Selamat Datang', // <-- Teks diubah
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF333333),
                  ),
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 12),

                // 3. GANTI TEKS SUBJUDUL DI SINI
                const Text(
                  'Bersama BLUD Pariwisata, Eksplorasi Banyumas Lebih Dekat!', // <-- Teks diubah
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey,
                  ),
                  textAlign: TextAlign.center, // Agar teks multi-baris tetap di tengah
                ),
                const SizedBox(height: 50),

                // Bagian tombol-tombol (tidak ada perubahan)
                ElevatedButton.icon(
                  onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const EmailLoginScreen()),
                      );

                  },
                  icon: const Icon(Icons.email, color: Colors.white),
                  label: const Text('Login with Email & Password'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF5856D6),
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                OutlinedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.login),
                  label: const Text('Sign in with Google'),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: Colors.black54,
                    side: const BorderSide(color: Colors.grey),
                    minimumSize: const Size(double.infinity, 50),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
                const SizedBox(height: 40),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account? ",
                      style: TextStyle(color: Colors.grey),
                    ),
                    GestureDetector(
                      onTap: () {
                        // Perintah untuk "mendorong" halaman baru ke layar
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const SignUpScreen()),
                        );
                      },
                      child: const Text(
                        'Sign up',
                        style: TextStyle(
                          color: Color(0xFF5856D6),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
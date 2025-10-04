import 'package:flutter/material.dart';
import 'login_screen.dart'; // Impor file screen yang baru kita buat

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'BLUD PARIWISATA',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'Poppins', // Opsional: Anda bisa menambahkan custom font nanti
      ),
      debugShowCheckedModeBanner: false, // Menghilangkan banner debug
      home: const LoginScreen(), // Halaman utama kita adalah LoginScreen
    );
  }
}
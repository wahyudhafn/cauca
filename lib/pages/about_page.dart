import 'package:flutter/material.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Tentang Aplikasi"),
        backgroundColor: Colors.blueAccent,
      ),
      body: const Padding(
        padding: EdgeInsets.all(20),
        child: Text(
          "Aplikasi Cuaca sederhana berbasis Flutter.\n"
          "Data cuaca diambil menggunakan API OpenWeatherMap.\n\n"
          "Dibuat untuk tugas pemrograman mobile.",
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }
}

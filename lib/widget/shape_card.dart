import 'package:calculator/screen/calculator_screen.dart';
import 'package:calculator/screen/shape_detail_screen.dart';
import 'package:flutter/material.dart';
// import 'detail_screen.dart'; // Tambahkan ini jika Anda sudah membuat screen untuk bentuk geometris lainnya

class ShapeCard extends StatelessWidget {
  final String name;
  final String iconPath;
  final String bgPath;

  const ShapeCard({
    super.key,
    required this.name,
    required this.iconPath,
    required this.bgPath,
  });

  void _navigateToScreen(BuildContext context) {
    if (name == 'Calculator') {
      // Arahkan ke Kalkulator Umum
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => CalculatorScreen(
            shapeName: name,
            iconPath: iconPath,
          ),
        ),
      );
    } else {
      // Arahkan ke Detail Screen Bentuk Geometris (Placeholder)
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => ShapeDetailScreen(
            shapeName: name,
            iconPath: iconPath,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.0), // Diperbesar agar sesuai margin di contoh Anda
      ),
      margin: const EdgeInsets.all(5), // Memberikan sedikit margin antar kartu
      child: InkWell(
        onTap: () => _navigateToScreen(context),

        borderRadius: BorderRadius.circular(20.0),
        child: Container(
          // Menghilangkan padding internal dan fokus pada Column
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.0),
            // Menghilangkan border karena Card sudah memberikan elevasi
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center, // Pusatkan konten seperti di contoh Anda
            children: <Widget>[
              // Icon Bentuk
              Container(
                width: 113, // Ukuran disesuaikan dengan contoh Anda
                height: 113,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10.0),
                  image: DecorationImage(
                    image: AssetImage(bgPath),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Center(
                  child: Image.asset(
                    iconPath,
                    width: 100, // Ukuran Icon di dalam background
                    height: 100,
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 10), // Spasi 10 seperti yang Anda tentukan
              // Nama Bentuk
              Text(
                name,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20, // Ukuran disesuaikan dengan contoh Anda
                  fontWeight: FontWeight.normal,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
import 'package:calculator/widget/shape_card.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Calculation App',
      theme: ThemeData(
        // Tema AppBar diatur di sini
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.blue.shade400,
          foregroundColor: Colors.white,
          centerTitle: true,
          titleTextStyle: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        primarySwatch: Colors.blue,
      ),
      home: const CalculationAppScreen(),
    );
  }
}

class CalculationAppScreen extends StatelessWidget {
  const CalculationAppScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Definisi data shapes tetap di sini
    final List<Map<String, String>> shapes = [
      {'name': 'Calculator', 'iconPath': 'assets/images/ic_calculator.png', 'bgPath': 'assets/images/bg_button_orange.png'},
      {'name': 'Square', 'iconPath': 'assets/images/ic_square.png', 'bgPath': 'assets/images/bg_button_pink.png'},
      {'name': 'Rectangle', 'iconPath': 'assets/images/ic_rectangle.png', 'bgPath': 'assets/images/bg_button_purple.png'},
      {'name': 'Triangle', 'iconPath': 'assets/images/ic_triangle.png', 'bgPath': 'assets/images/bg_button_green.png'},
      {'name': 'Rhombus', 'iconPath': 'assets/images/ic_rhombus.png', 'bgPath': 'assets/images/bg_button_orange.png'},
      {'name': 'Parallelogram', 'iconPath': 'assets/images/ic_parallelogram.png', 'bgPath': 'assets/images/bg_button_blue.png'},
      {'name': 'Circle', 'iconPath': 'assets/images/ic_circle.png', 'bgPath': 'assets/images/bg_button_green.png'},
      {'name': 'Trapeze', 'iconPath': 'assets/images/ic_trapeze.png', 'bgPath': 'assets/images/bg_button_purple.png'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Calculator"),
      ),
      body: Stack(
        children: [
          // Latar Belakang
          Positioned.fill(
            child: Image.asset(
              'assets/images/background.png',
              fit: BoxFit.cover,
              // Menggunakan double.infinity (atau BoxFit.cover) sudah cukup,
              // tidak perlu mengatur height: 900 secara spesifik.
            ),
          ),

          // Grid Kartu Bentuk menggunakan GridView.builder untuk efisiensi
          // GridView.builder secara otomatis menangani padding/margin di dalamnya
          // dan GridView.count jika itemnya statis. Kita gunakan builder
          // karena data berasal dari list.
          Padding(
            padding: const EdgeInsets.only(top: 20.0, left: 10.0, right: 10.0), // Padding dari atas
            child: GridView.builder(
              padding: const EdgeInsets.all(10.0), // Padding di sekitar grid
              itemCount: shapes.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2, // 2 kolom
                crossAxisSpacing: 15.0, // Jarak antar kolom
                mainAxisSpacing: 15.0, // Jarak antar baris
                childAspectRatio: 1.0, // Bentuk kartu kotak
              ),
              itemBuilder: (context, index) {
                // Menggunakan ShapeCard untuk setiap item
                return ShapeCard(
                  name: shapes[index]['name']!,
                  iconPath: shapes[index]['iconPath']!,
                  bgPath: shapes[index]['bgPath']!,
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
import 'package:flutter/material.dart';

// ------------------------------------------------------------------
// 1. CalculationInput: TextField standar untuk input angka
// ------------------------------------------------------------------
class CalculationInput extends StatelessWidget {
  final TextEditingController controller;
  final String label;

  const CalculationInput({super.key, required this.controller, required this.label});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        labelText: label,
        hintText: 'Masukkan nilai $label',
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }
}

// ------------------------------------------------------------------
// 2. ResultCard: Kartu untuk menampilkan hasil
// ------------------------------------------------------------------
class ResultCard extends StatelessWidget {
  final String title;
  final String result;
  final Color color;

  const ResultCard({super.key, required this.title, required this.result, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14, color: Colors.grey)),
              Text(
                result,
                style: const TextStyle(fontSize: 30, fontWeight: FontWeight.bold, color: Colors.black87),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------------
// 3. CalculationLayout: Layout utama untuk semua screen perhitungan
// ------------------------------------------------------------------
class CalculationLayout extends StatelessWidget {
  final String shapeName;
  final String iconPath;
  final List<Widget> calculationFields;
  final VoidCallback calculateAction;
  final VoidCallback clearAction;
  final List<Widget> results;

  const CalculationLayout({
    super.key,
    required this.shapeName,
    required this.iconPath,
    required this.calculationFields,
    required this.calculateAction,
    required this.clearAction,
    required this.results,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Gambar Bentuk
        Center(
          child: Image.asset(
            iconPath,
            width: 100,
            height: 100,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Hitung Luas & Keliling $shapeName',
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
          textAlign: TextAlign.center,
        ),
        const Divider(height: 30),

        // Input Fields
        ...calculationFields,
        const SizedBox(height: 20),

        // Tombol Hitung dan Hapus
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: calculateAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.blue.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('HITUNG', style: TextStyle(fontSize: 16)),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: ElevatedButton(
                onPressed: clearAction,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade400,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('HAPUS', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
        const Divider(height: 40),

        // Hasil Perhitungan
        ...results,
      ],
    );
  }
}
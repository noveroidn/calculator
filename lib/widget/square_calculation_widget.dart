import 'package:flutter/material.dart';

class SquareCalculationWidget extends StatefulWidget {
  final String iconPath;
  const SquareCalculationWidget({super.key, required this.iconPath});

  @override
  State<SquareCalculationWidget> createState() => _SquareCalculationWidgetState();
}

class _SquareCalculationWidgetState extends State<SquareCalculationWidget> {
  final TextEditingController _sisiController = TextEditingController();
  double? _sisi;
  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateSquare() {
    setState(() {
      _sisi = double.tryParse(_sisiController.text);

      if (_sisi == null || _sisi! <= 0) {
        _luasResult = 'Invalid';
        _kelilingResult = 'Invalid';
        return;
      }

      final double luas = _sisi! * _sisi!;
      final double keliling = 4 * _sisi!;

      _luasResult = luas.toStringAsFixed(2);
      _kelilingResult = keliling.toStringAsFixed(2);
    });
  }

  void _clearFields() {
    _sisiController.clear();
    setState(() {
      _sisi = null;
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        // Gambar Bentuk
        Image.asset(
          widget.iconPath,
          width: 100,
          height: 100,
        ),
        const SizedBox(height: 20),
        const Text(
          'Hitung Luas & Keliling Persegi',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.blue),
          textAlign: TextAlign.center,
        ),
        const Divider(height: 30),

        // Input Sisi
        TextField(
          controller: _sisiController,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
            labelText: 'Panjang Sisi (s)',
            hintText: 'Masukkan nilai sisi',
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
          ),
        ),
        const SizedBox(height: 20),

        // Tombol Hitung dan Hapus
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _calculateSquare,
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
                onPressed: _clearFields,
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
        _buildResultCard('Luas (L = s × s)', _luasResult, Colors.green.shade50),
        const SizedBox(height: 15),
        _buildResultCard('Keliling (K = 4 × s)', _kelilingResult, Colors.orange.shade50),
      ],
    );
  }

  // Widget Pembantu untuk Menampilkan Hasil
  Widget _buildResultCard(String title, String result, Color color) {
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
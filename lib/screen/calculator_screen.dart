import 'package:flutter/material.dart';

// Import untuk penggunaan asset gambar
// Pastikan 'assets/images/ic_calculator.png' ada
// dan 'assets/images/bg_button_blue.png', dll., ada jika ingin desainnya sama
// Kita akan menggunakan warna solid untuk latar belakang tombol di screen ini.

class CalculatorScreen extends StatefulWidget {
  final String shapeName; // Akan selalu 'Calculator'
  final String iconPath; // Path ke 'ic_calculator.png'

  const CalculatorScreen({
    super.key,
    required this.shapeName,
    required this.iconPath,
  });

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  // Controller untuk input field
  final TextEditingController _number1Controller = TextEditingController();
  final TextEditingController _number2Controller = TextEditingController();

  String _result = '0';

  // Fungsi untuk melakukan operasi perhitungan
  void _calculate(String operation) {
    // Ambil nilai dari controller dan konversi ke double
    final double? num1 = double.tryParse(_number1Controller.text);
    final double? num2 = double.tryParse(_number2Controller.text);

    // Cek jika input tidak valid
    if (num1 == null || num2 == null) {
      setState(() {
        _result = 'Invalid Input';
      });
      return;
    }

    double res = 0;

    switch (operation) {
      case '+':
        res = num1 + num2;
        break;
      case '-':
        res = num1 - num2;
        break;
      case 'x':
        res = num1 * num2;
        break;
      case ':':
        if (num2 == 0) {
          setState(() {
            _result = 'Error: Divide by 0';
          });
          return;
        }
        res = num1 / num2;
        break;
      default:
        _result = 'Error';
        return;
    }

    // Update state dengan hasil perhitungan
    setState(() {
      // Menampilkan hasil sebagai bilangan bulat jika tidak ada desimal
      _result = res % 1 == 0 ? res.toInt().toString() : res.toStringAsFixed(2);
    });
  }

  // Fungsi untuk menghapus semua input
  void _clear() {
    _number1Controller.clear();
    _number2Controller.clear();
    setState(() {
      _result = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    // Latar belakang seperti gambar, warna biru muda
    return Scaffold(
      backgroundColor: const Color(0xFFE3F2FD), // Warna biru muda (Light Blue 50)
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: Colors.transparent, // Transparan agar background body terlihat
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: <Widget>[
            // --- Icon Kalkulator ---
            Container(
              margin: const EdgeInsets.only(bottom: 20),
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              // Menggunakan asset icon kalkulator
              child: Image.asset(widget.iconPath, fit: BoxFit.cover),
            ),

            const Text(
              'Calculator',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),

            // --- Input Fields ---
            _buildInputField(_number1Controller, 'Masukkan Angka Pertama'),
            const SizedBox(height: 15),
            _buildInputField(_number2Controller, 'Masukkan Angka Kedua'),
            const SizedBox(height: 30),

            // --- Tombol Operasi (+ - : x) ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: <Widget>[
                _buildOperationButton('+', () => _calculate('+')),
                _buildOperationButton('-', () => _calculate('-')),
                _buildOperationButton(':', () => _calculate(':')),
                _buildOperationButton('x', () => _calculate('x')),
              ],
            ),
            const SizedBox(height: 15),

            // --- Tombol Delete ---
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: _clear,
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF424242), // Dark Grey
                  padding: const EdgeInsets.symmetric(vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Delete', style: TextStyle(color: Colors.white, fontSize: 16)),
              ),
            ),
            const SizedBox(height: 30),

            // --- Result Card ---
            _buildResultCard(),
          ],
        ),
      ),
    );
  }

  // Widget Pembantu untuk Input Field
  Widget _buildInputField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      keyboardType: TextInputType.number,
      decoration: InputDecoration(
        hintText: hint,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
          borderSide: BorderSide.none,
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),
    );
  }

  // Widget Pembantu untuk Tombol Operasi
  Widget _buildOperationButton(String text, VoidCallback onPressed) {
    return Container(
      width: 70,
      height: 60,
      decoration: BoxDecoration(
        color: const Color(0xFF424242), // Dark Grey
        borderRadius: BorderRadius.circular(10),
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(10),
          child: Center(
            child: Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }

  // Widget Pembantu untuk Kartu Hasil
  Widget _buildResultCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
      decoration: BoxDecoration(
        color: const Color(0xFFC5CAE9), // Warna ungu muda seperti di gambar
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          const Text(
            'Result',
            style: TextStyle(
              fontSize: 18,
              color: Color(0xFF424242),
              fontWeight: FontWeight.w500,
            ),
          ),
          const SizedBox(height: 10),
          Text(
            _result,
            style: const TextStyle(
              fontSize: 48,
              fontWeight: FontWeight.w900,
              color: Colors.black,
            ),
          ),
        ],
      ),
    );
  }
}
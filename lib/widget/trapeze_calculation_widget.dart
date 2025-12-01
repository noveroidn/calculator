import 'package:flutter/material.dart';
import 'calculation_helpers.dart';

class TrapezeCalculationWidget extends StatefulWidget {
  final String iconPath;
  const TrapezeCalculationWidget({super.key, required this.iconPath});

  @override
  State<TrapezeCalculationWidget> createState() => _TrapezeCalculationWidgetState();
}

class _TrapezeCalculationWidgetState extends State<TrapezeCalculationWidget> {
  // Untuk Luas
  final TextEditingController _sisiAtasController = TextEditingController();
  final TextEditingController _sisiBawahController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();

  // Untuk Keliling
  final TextEditingController _sisiMiring1Controller = TextEditingController();
  final TextEditingController _sisiMiring2Controller = TextEditingController();

  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateTrapeze() {
    setState(() {
      // Input Luas
      final double? a = double.tryParse(_sisiAtasController.text);
      final double? b = double.tryParse(_sisiBawahController.text);
      final double? t = double.tryParse(_tinggiController.text);

      // Input Keliling (sisi atas dan bawah sudah diambil dari a dan b)
      final double? sm1 = double.tryParse(_sisiMiring1Controller.text);
      final double? sm2 = double.tryParse(_sisiMiring2Controller.text);

      // Hitung Luas
      if (a != null && b != null && t != null && a > 0 && b > 0 && t > 0) {
        final double luas = 0.5 * (a + b) * t;
        _luasResult = luas.toStringAsFixed(2);
      } else {
        _luasResult = 'Invalid';
      }

      // Hitung Keliling
      if (a != null && b != null && sm1 != null && sm2 != null && a > 0 && b > 0 && sm1 > 0 && sm2 > 0) {
        final double keliling = a + b + sm1 + sm2;
        _kelilingResult = keliling.toStringAsFixed(2);
      } else {
        _kelilingResult = 'Invalid';
      }
    });
  }

  void _clearFields() {
    _sisiAtasController.clear();
    _sisiBawahController.clear();
    _tinggiController.clear();
    _sisiMiring1Controller.clear();
    _sisiMiring2Controller.clear();
    setState(() {
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculationLayout(
      shapeName: 'Trapesium',
      iconPath: widget.iconPath,
      calculationFields: [
        const Text('Sisi Atas (a):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisiAtasController, label: 'Sisi Atas'),
        const SizedBox(height: 10),
        const Text('Sisi Bawah (b):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisiBawahController, label: 'Sisi Bawah'),
        const SizedBox(height: 10),
        const Text('Tinggi (t):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _tinggiController, label: 'Tinggi (untuk Luas)'),
        const Divider(height: 30),
        const Text('Sisi Miring 1:', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisiMiring1Controller, label: 'Sisi Miring 1 (untuk Keliling)'),
        const SizedBox(height: 10),
        const Text('Sisi Miring 2:', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisiMiring2Controller, label: 'Sisi Miring 2 (untuk Keliling)'),
      ],
      calculateAction: _calculateTrapeze,
      clearAction: _clearFields,
      results: [
        ResultCard(title: 'Luas (L = ½(a+b)t)', result: _luasResult, color: Colors.green.shade50),
        const SizedBox(height: 15),
        ResultCard(title: 'Keliling (K = a+b+s1+s2)', result: _kelilingResult, color: Colors.orange.shade50),
      ],
    );
  }
}
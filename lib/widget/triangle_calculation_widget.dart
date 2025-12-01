import 'package:flutter/material.dart';
import 'calculation_helpers.dart';

class TriangleCalculationWidget extends StatefulWidget {
  final String iconPath;
  const TriangleCalculationWidget({super.key, required this.iconPath});

  @override
  State<TriangleCalculationWidget> createState() => _TriangleCalculationWidgetState();
}

class _TriangleCalculationWidgetState extends State<TriangleCalculationWidget> {
  final TextEditingController _alasController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  final TextEditingController _sisi1Controller = TextEditingController();
  final TextEditingController _sisi2Controller = TextEditingController();
  final TextEditingController _sisi3Controller = TextEditingController();

  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateTriangle() {
    setState(() {
      final double? a = double.tryParse(_alasController.text);
      final double? t = double.tryParse(_tinggiController.text);
      final double? s1 = double.tryParse(_sisi1Controller.text);
      final double? s2 = double.tryParse(_sisi2Controller.text);
      final double? s3 = double.tryParse(_sisi3Controller.text);

      // Hitung Luas
      if (a != null && t != null && a > 0 && t > 0) {
        final double luas = 0.5 * a * t;
        _luasResult = luas.toStringAsFixed(2);
      } else {
        _luasResult = 'Invalid';
      }

      // Hitung Keliling
      if (s1 != null && s2 != null && s3 != null && s1 > 0 && s2 > 0 && s3 > 0) {
        final double keliling = s1 + s2 + s3;
        _kelilingResult = keliling.toStringAsFixed(2);
      } else {
        _kelilingResult = 'Invalid';
      }
    });
  }

  void _clearFields() {
    _alasController.clear();
    _tinggiController.clear();
    _sisi1Controller.clear();
    _sisi2Controller.clear();
    _sisi3Controller.clear();
    setState(() {
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculationLayout(
      shapeName: 'Segitiga',
      iconPath: widget.iconPath,
      calculationFields: [
        // Input untuk Luas
        const Text('Untuk Luas:', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _alasController, label: 'Alas (a)'),
        const SizedBox(height: 10),
        CalculationInput(controller: _tinggiController, label: 'Tinggi (t)'),
        const Divider(height: 30),
        // Input untuk Keliling
        const Text('Untuk Keliling:', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisi1Controller, label: 'Sisi 1'),
        const SizedBox(height: 10),
        CalculationInput(controller: _sisi2Controller, label: 'Sisi 2'),
        const SizedBox(height: 10),
        CalculationInput(controller: _sisi3Controller, label: 'Sisi 3'),
      ],
      calculateAction: _calculateTriangle,
      clearAction: _clearFields,
      results: [
        ResultCard(title: 'Luas (L = ½ × a × t)', result: _luasResult, color: Colors.green.shade50),
        const SizedBox(height: 15),
        ResultCard(title: 'Keliling (K = s1 + s2 + s3)', result: _kelilingResult, color: Colors.orange.shade50),
      ],
    );
  }
}
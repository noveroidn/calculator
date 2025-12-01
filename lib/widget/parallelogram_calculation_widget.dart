import 'package:flutter/material.dart';
import 'calculation_helpers.dart';

class ParallelogramCalculationWidget extends StatefulWidget {
  final String iconPath;
  const ParallelogramCalculationWidget({super.key, required this.iconPath});

  @override
  State<ParallelogramCalculationWidget> createState() => _ParallelogramCalculationWidgetState();
}

class _ParallelogramCalculationWidgetState extends State<ParallelogramCalculationWidget> {
  final TextEditingController _alasController = TextEditingController();
  final TextEditingController _tinggiController = TextEditingController();
  final TextEditingController _sisiMiringController = TextEditingController();

  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateParallelogram() {
    setState(() {
      final double? a = double.tryParse(_alasController.text);
      final double? t = double.tryParse(_tinggiController.text);
      final double? b = double.tryParse(_sisiMiringController.text);

      // Hitung Luas
      if (a != null && t != null && a > 0 && t > 0) {
        final double luas = a * t;
        _luasResult = luas.toStringAsFixed(2);
      } else {
        _luasResult = 'Invalid';
      }

      // Hitung Keliling
      if (a != null && b != null && a > 0 && b > 0) {
        final double keliling = 2 * (a + b);
        _kelilingResult = keliling.toStringAsFixed(2);
      } else {
        _kelilingResult = 'Invalid';
      }
    });
  }

  void _clearFields() {
    _alasController.clear();
    _tinggiController.clear();
    _sisiMiringController.clear();
    setState(() {
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculationLayout(
      shapeName: 'Jajar Genjang',
      iconPath: widget.iconPath,
      calculationFields: [
        const Text('Alas (a):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _alasController, label: 'Alas'),
        const SizedBox(height: 10),
        const Text('Tinggi (t):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _tinggiController, label: 'Tinggi'),
        const Divider(height: 30),
        const Text('Sisi Miring (b) untuk Keliling:', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisiMiringController, label: 'Sisi Miring'),
      ],
      calculateAction: _calculateParallelogram,
      clearAction: _clearFields,
      results: [
        ResultCard(title: 'Luas (L = a × t)', result: _luasResult, color: Colors.green.shade50),
        const SizedBox(height: 15),
        ResultCard(title: 'Keliling (K = 2(a+b))', result: _kelilingResult, color: Colors.orange.shade50),
      ],
    );
  }
}
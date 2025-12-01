import 'package:flutter/material.dart';
import 'calculation_helpers.dart';

class RhombusCalculationWidget extends StatefulWidget {
  final String iconPath;
  const RhombusCalculationWidget({super.key, required this.iconPath});

  @override
  State<RhombusCalculationWidget> createState() => _RhombusCalculationWidgetState();
}

class _RhombusCalculationWidgetState extends State<RhombusCalculationWidget> {
  final TextEditingController _diag1Controller = TextEditingController();
  final TextEditingController _diag2Controller = TextEditingController();
  final TextEditingController _sisiController = TextEditingController();

  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateRhombus() {
    setState(() {
      final double? d1 = double.tryParse(_diag1Controller.text);
      final double? d2 = double.tryParse(_diag2Controller.text);
      final double? s = double.tryParse(_sisiController.text);

      // Hitung Luas
      if (d1 != null && d2 != null && d1 > 0 && d2 > 0) {
        final double luas = 0.5 * d1 * d2;
        _luasResult = luas.toStringAsFixed(2);
      } else {
        _luasResult = 'Invalid';
      }

      // Hitung Keliling
      if (s != null && s > 0) {
        final double keliling = 4 * s;
        _kelilingResult = keliling.toStringAsFixed(2);
      } else {
        _kelilingResult = 'Invalid';
      }
    });
  }

  void _clearFields() {
    _diag1Controller.clear();
    _diag2Controller.clear();
    _sisiController.clear();
    setState(() {
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculationLayout(
      shapeName: 'Belah Ketupat',
      iconPath: widget.iconPath,
      calculationFields: [
        const Text('Diagonal 1 (d1):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _diag1Controller, label: 'Diagonal 1'),
        const SizedBox(height: 10),
        const Text('Diagonal 2 (d2):', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _diag2Controller, label: 'Diagonal 2'),
        const Divider(height: 30),
        const Text('Sisi (s) untuk Keliling:', style: TextStyle(fontWeight: FontWeight.w600)),
        CalculationInput(controller: _sisiController, label: 'Sisi'),
      ],
      calculateAction: _calculateRhombus,
      clearAction: _clearFields,
      results: [
        ResultCard(title: 'Luas (L = ½ × d1 × d2)', result: _luasResult, color: Colors.green.shade50),
        const SizedBox(height: 15),
        ResultCard(title: 'Keliling (K = 4 × s)', result: _kelilingResult, color: Colors.orange.shade50),
      ],
    );
  }
}
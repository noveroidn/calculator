import 'package:flutter/material.dart';
import 'dart:math'; // Untuk konstanta pi
import 'calculation_helpers.dart';

class CircleCalculationWidget extends StatefulWidget {
  final String iconPath;
  const CircleCalculationWidget({super.key, required this.iconPath});

  @override
  State<CircleCalculationWidget> createState() => _CircleCalculationWidgetState();
}

class _CircleCalculationWidgetState extends State<CircleCalculationWidget> {
  final TextEditingController _jariJariController = TextEditingController();

  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateCircle() {
    setState(() {
      final double? r = double.tryParse(_jariJariController.text);

      if (r == null || r <= 0) {
        _luasResult = 'Invalid';
        _kelilingResult = 'Invalid';
        return;
      }

      final double luas = pi * r * r;
      final double keliling = 2 * pi * r;

      _luasResult = luas.toStringAsFixed(2);
      _kelilingResult = keliling.toStringAsFixed(2);
    });
  }

  void _clearFields() {
    _jariJariController.clear();
    setState(() {
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculationLayout(
      shapeName: 'Lingkaran',
      iconPath: widget.iconPath,
      calculationFields: [
        CalculationInput(controller: _jariJariController, label: 'Jari-jari (r)'),
      ],
      calculateAction: _calculateCircle,
      clearAction: _clearFields,
      results: [
        ResultCard(title: 'Luas (L = πr²)', result: _luasResult, color: Colors.green.shade50),
        const SizedBox(height: 15),
        ResultCard(title: 'Keliling (K = 2πr)', result: _kelilingResult, color: Colors.orange.shade50),
      ],
    );
  }
}
import 'package:flutter/material.dart';
import 'calculation_helpers.dart'; // Asumsikan helper widget ada (Lihat bagian bawah)

class RectangleCalculationWidget extends StatefulWidget {
  final String iconPath;
  const RectangleCalculationWidget({super.key, required this.iconPath});

  @override
  State<RectangleCalculationWidget> createState() => _RectangleCalculationWidgetState();
}

class _RectangleCalculationWidgetState extends State<RectangleCalculationWidget> {
  final TextEditingController _panjangController = TextEditingController();
  final TextEditingController _lebarController = TextEditingController();
  String _luasResult = '0';
  String _kelilingResult = '0';

  void _calculateRectangle() {
    setState(() {
      final double? p = double.tryParse(_panjangController.text);
      final double? l = double.tryParse(_lebarController.text);

      if (p == null || l == null || p <= 0 || l <= 0) {
        _luasResult = 'Invalid';
        _kelilingResult = 'Invalid';
        return;
      }

      final double luas = p * l;
      final double keliling = 2 * (p + l);

      _luasResult = luas.toStringAsFixed(2);
      _kelilingResult = keliling.toStringAsFixed(2);
    });
  }

  void _clearFields() {
    _panjangController.clear();
    _lebarController.clear();
    setState(() {
      _luasResult = '0';
      _kelilingResult = '0';
    });
  }

  @override
  Widget build(BuildContext context) {
    return CalculationLayout( // Widget layout yang disederhanakan (lihat di bawah)
      shapeName: 'Persegi Panjang',
      iconPath: widget.iconPath,
      calculationFields: [
        CalculationInput(controller: _panjangController, label: 'Panjang (p)'),
        const SizedBox(height: 15),
        CalculationInput(controller: _lebarController, label: 'Lebar (l)'),
      ],
      calculateAction: _calculateRectangle,
      clearAction: _clearFields,
      results: [
        ResultCard(title: 'Luas (L = p × l)', result: _luasResult, color: Colors.green.shade50),
        const SizedBox(height: 15),
        ResultCard(title: 'Keliling (K = 2(p+l))', result: _kelilingResult, color: Colors.orange.shade50),
      ],
    );
  }
}
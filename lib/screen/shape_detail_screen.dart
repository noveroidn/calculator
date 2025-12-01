// File: lib/widget/shape_detail_screen.dart

import 'package:flutter/material.dart';

// Menggunakan import path absolut (package:calculator/widget/)
import 'package:calculator/widget/square_calculation_widget.dart';
import 'package:calculator/widget/rectangle_calculation_widget.dart';
import 'package:calculator/widget/triangle_calculation_widget.dart';
import 'package:calculator/widget/rhombus_calculation_widget.dart';
import 'package:calculator/widget/parallelogram_calculation_widget.dart';
import 'package:calculator/widget/circle_calculation_widget.dart';
import 'package:calculator/widget/trapeze_calculation_widget.dart';


class ShapeDetailScreen extends StatelessWidget {
  final String shapeName;
  final String iconPath;

  const ShapeDetailScreen({
    super.key,
    required this.shapeName,
    required this.iconPath,
  });

  // Widget yang akan menampilkan logika perhitungan sesuai nama bentuk
  Widget _getCalculationWidget(String name) {
    switch (name) {
      case 'Square':
        return SquareCalculationWidget(iconPath: iconPath);
      case 'Rectangle':
        return RectangleCalculationWidget(iconPath: iconPath);
      case 'Triangle':
        return TriangleCalculationWidget(iconPath: iconPath);
      case 'Rhombus':
        return RhombusCalculationWidget(iconPath: iconPath);
      case 'Parallelogram':
        return ParallelogramCalculationWidget(iconPath: iconPath);
      case 'Circle':
        return CircleCalculationWidget(iconPath: iconPath);
      case 'Trapeze':
        return TrapezeCalculationWidget(iconPath: iconPath);
      default:
        return Center(
          child: Text('Perhitungan untuk $name belum tersedia.', style: const TextStyle(fontSize: 18)),
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Perhitungan $shapeName'),
        backgroundColor: Colors.blue.shade400,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: _getCalculationWidget(shapeName),
      ),
    );
  }
}
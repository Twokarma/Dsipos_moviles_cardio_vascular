import 'package:flutter/material.dart';

Color colorCategoria(String c) {
  switch (c.toLowerCase()) {
    case 'bajo':
      return Colors.green;
    case 'moderado':
      return Colors.orange;
    case 'elevado':
      return Colors.red;
    default:
      return Colors.grey;
  }
}

class ChipCategoria extends StatelessWidget {
  final String categoria;
  const ChipCategoria(this.categoria, {super.key});

  @override
  Widget build(BuildContext context) {
    final c = colorCategoria(categoria);
    return Chip(
      label: Text(categoria.isEmpty ? '—' : categoria.toUpperCase(),
          style: TextStyle(color: c, fontWeight: FontWeight.bold)),
      backgroundColor: c.withOpacity(0.12),
      side: BorderSide(color: c),
    );
  }
}

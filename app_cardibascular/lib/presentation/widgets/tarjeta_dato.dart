import 'package:flutter/material.dart';

class TarjetaDato extends StatelessWidget {
  final IconData icono;
  final Color colorIcono;
  final String valor;
  final String etiqueta;
  const TarjetaDato({
    super.key,
    required this.icono,
    required this.valor,
    required this.etiqueta,
    this.colorIcono = const Color(0xFFFFC21A),
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 1,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 20),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(icono, color: colorIcono),
          Text(valor, style: const TextStyle(fontSize: 18, color: Color(0xFF0A8FBF))),
          Text(etiqueta, style: const TextStyle(fontSize: 12, color: Colors.grey)),
        ]),
      ),
    );
  }
}

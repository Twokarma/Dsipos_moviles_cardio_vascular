import 'dart:math';
import 'package:flutter/material.dart';

class GraficaRueda extends StatelessWidget {
  final double porcentaje; // 0..1
  const GraficaRueda({super.key, required this.porcentaje});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 180,
      height: 180,
      child: CustomPaint(
        painter: _RuedaPainter(porcentaje),
        child: Center(
          child: Text('${(porcentaje * 100).round()}%',
              style: const TextStyle(
                  fontSize: 32, color: Color(0xFF29AFC6), fontWeight: FontWeight.bold)),
        ),
      ),
    );
  }
}

class _RuedaPainter extends CustomPainter {
  final double p;
  _RuedaPainter(this.p);

  @override
  void paint(Canvas canvas, Size size) {
    const grosor = 22.0;
    final r = (Offset.zero & size).deflate(grosor / 2);
    Paint pincel(Color c) => Paint()
      ..color = c
      ..style = PaintingStyle.stroke
      ..strokeWidth = grosor;
    canvas.drawArc(r, -pi / 2, 2 * pi * p, false, pincel(const Color(0xFF29AFC6)));
    canvas.drawArc(r, -pi / 2 + 2 * pi * p, 2 * pi * (1 - p), false,
        pincel(const Color(0xFFFFC21A)));
  }

  @override
  bool shouldRepaint(covariant _RuedaPainter old) => old.p != p;
}

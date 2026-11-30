import 'package:flutter/material.dart';

class GraficaLineal extends StatelessWidget {
  final List<double> datos; // 0..1
  final String etiqueta;
  const GraficaLineal({super.key, required this.datos, required this.etiqueta});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      width: double.infinity,
      child: CustomPaint(painter: _LineaPainter(List.of(datos), etiqueta)),
    );
  }
}

class _LineaPainter extends CustomPainter {
  final List<double> datos;
  final String etiqueta;
  _LineaPainter(this.datos, this.etiqueta);

  @override
  void paint(Canvas canvas, Size size) {
    const margen = 36.0;
    final w = size.width - margen - 12;
    final h = size.height - 28;
    final grid = Paint()..color = Colors.grey.shade300;
    final linea = Paint()
      ..color = const Color(0xFF29AFC6)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    final punto = Paint()..color = const Color(0xFF29AFC6);

    void texto(String t, Offset o) {
      final tp = TextPainter(
          text: TextSpan(text: t, style: const TextStyle(fontSize: 10, color: Colors.grey)),
          textDirection: TextDirection.ltr)
        ..layout();
      tp.paint(canvas, o);
    }

    for (var i = 0; i <= 4; i++) {
      final y = h - h * i / 4;
      canvas.drawLine(Offset(margen, y), Offset(size.width, y), grid);
      texto('${i * 25}%', Offset(0, y - 6));
    }
    if (datos.length < 2) return;

    final paso = w / (datos.length - 1);
    final pts = [
      for (var i = 0; i < datos.length; i++)
        Offset(margen + paso * i, h - h * datos[i].clamp(0.0, 1.0))
    ];
    final path = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      path.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(path, linea);
    for (var i = 0; i < pts.length; i++) {
      canvas.drawCircle(pts[i], 6, punto);
      texto('$etiqueta ${i + 1}', Offset(pts[i].dx - 12, h + 8));
    }
  }

  @override
  bool shouldRepaint(covariant _LineaPainter old) => true;
}

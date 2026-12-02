import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/graficas_controller.dart';
import 'widgets/chip_categoria.dart';
import 'widgets/grafica_lineal.dart';
import 'widgets/grafica_rueda.dart';
import 'widgets/skeleton.dart';

class GraficasPage extends GetView<GraficasController> {
  const GraficasPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gráficas'),
        backgroundColor: const Color(0xFF2FB0C6),
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        Obx(() => SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Semana')),
                ButtonSegment(value: 1, label: Text('Mes')),
                ButtonSegment(value: 2, label: Text('Año')),
              ],
              selected: {controller.periodo.value},
              onSelectionChanged: (s) => controller.cambiarPeriodo(s.first),
            )),
        const SizedBox(height: 12),
        Obx(() {
          if (controller.cargando.value && controller.serie.isEmpty) {
            return const Column(children: [
              SkeletonTarjeta(height: 250),
              SkeletonTarjeta(height: 270),
              SkeletonTarjeta(height: 90),
            ]);
          }
          return Column(children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(children: [
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Último riesgo',
                          style: TextStyle(fontSize: 18, color: Color(0xFF1B7CA8)))),
                  const SizedBox(height: 16),
                  GraficaRueda(porcentaje: controller.ultimo),
                ]),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Evolución de mi riesgo',
                      style: TextStyle(fontSize: 18, color: Color(0xFF1B7CA8))),
                  const SizedBox(height: 16),
                  controller.serie.length < 2
                      ? const Padding(
                          padding: EdgeInsets.all(24),
                          child: Text('Necesitas al menos 2 chequeos en este período.'))
                      : GraficaLineal(datos: controller.serie.toList(), etiqueta: 'C'),
                ]),
              ),
            ),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  const Text('Distribución por categoría',
                      style: TextStyle(fontSize: 18, color: Color(0xFF1B7CA8))),
                  const SizedBox(height: 8),
                  Wrap(spacing: 8, children: [
                    for (final e in controller.distribucion.entries)
                      Chip(
                          label: Text('${e.key}: ${e.value}'),
                          backgroundColor: colorCategoria(e.key).withOpacity(0.15)),
                  ]),
                ]),
              ),
            ),
          ]);
        }),
        // Reporte en PDF
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Row(children: [
                Icon(Icons.picture_as_pdf, color: Color(0xFFD32F2F)),
                SizedBox(width: 10),
                Text('Reporte en PDF',
                    style: TextStyle(fontSize: 18, color: Color(0xFF1B7CA8))),
              ]),
              const SizedBox(height: 8),
              const Text(
                  'Descarga un PDF con todos los chequeos que registraste: fecha, riesgo, categoría y tus valores.',
                  style: TextStyle(fontSize: 13, color: Colors.black54)),
              const SizedBox(height: 12),
              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFFC21A),
                        foregroundColor: Colors.white,
                        shape:
                            RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      ),
                      onPressed: controller.generandoPdf.value ? null : controller.descargarPdf,
                      icon: controller.generandoPdf.value
                          ? const SizedBox(
                              width: 18,
                              height: 18,
                              child: CircularProgressIndicator(
                                  strokeWidth: 2.2, color: Colors.white))
                          : const Icon(Icons.download),
                      label: Text(
                          controller.generandoPdf.value ? 'Generando...' : 'Descargar PDF'),
                    ),
                  )),
            ]),
          ),
        ),
      ]),
    );
  }
}

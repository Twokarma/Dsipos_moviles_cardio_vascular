import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/graficas_controller.dart';
import 'widgets/grafica_lineal.dart';
import 'widgets/grafica_rueda.dart';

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
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Obx(() => Column(children: [
                  const Align(
                      alignment: Alignment.centerLeft,
                      child: Text('Días de cumplimiento',
                          style: TextStyle(fontSize: 18, color: Color(0xFF1B7CA8)))),
                  const SizedBox(height: 16),
                  GraficaRueda(porcentaje: controller.porcentaje),
                  const SizedBox(height: 8),
                  Text('Cumplidos: ${controller.cumplidos}  ·  Incumplidos: ${controller.incumplidos}'),
                ])),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Mi cumplimiento',
                  style: TextStyle(fontSize: 18, color: Color(0xFF1B7CA8))),
              const SizedBox(height: 16),
              Obx(() => GraficaLineal(datos: controller.serie, etiqueta: controller.etiqueta)),
            ]),
          ),
        ),
      ]),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/resultado_controller.dart';
import 'widgets/chip_categoria.dart';
import 'widgets/grafica_rueda.dart';
import 'widgets/skeleton.dart';

class ResultadoPage extends GetView<ResultadoController> {
  const ResultadoPage({super.key});

  @override
  Widget build(BuildContext context) {
    final r = controller.registro.value;
    return Scaffold(
      appBar: AppBar(title: const Text('Resultado'), backgroundColor: const Color(0xFF2FB0C6)),
      body: r == null
          ? const Center(child: Text('Sin resultado'))
          : ListView(padding: const EdgeInsets.all(16), children: [
              Center(child: GraficaRueda(porcentaje: r.probabilidad)),
              Center(child: ChipCategoria(r.categoria)),
              const SizedBox(height: 16),
              if (r.factores.isNotEmpty) ...[
                const Text('Qué influyó más', style: TextStyle(fontSize: 18)),
                for (final f in r.factores)
                  ListTile(
                    dense: true,
                    leading: Icon(f.aumenta ? Icons.arrow_upward : Icons.arrow_downward,
                        color: f.aumenta ? Colors.red : Colors.green),
                    title: Text(f.etiqueta),
                    subtitle: Text(f.aumenta ? 'Aumenta el riesgo' : 'Disminuye el riesgo'),
                  ),
              ],
              const SizedBox(height: 8),
              const Text('Consejos', style: TextStyle(fontSize: 18)),
              Obx(() => controller.cargando.value
                  ? const SkeletonLista(items: 3)
                  : Column(children: [
                      for (final c in controller.consejos)
                        ListTile(
                            dense: true,
                            leading: const Icon(Icons.lightbulb_outline),
                            title: Text(c.area),
                            subtitle: Text(c.texto)),
                    ])),
              const SizedBox(height: 16),
              const Text(
                  'Herramienta educativa y preventiva. No sustituye el diagnóstico de un cardiólogo.',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ]),
    );
  }
}

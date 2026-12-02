import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/evaluacion_controller.dart';

class EvaluacionPage extends GetView<EvaluacionController> {
  const EvaluacionPage({super.key});

  Widget _num(TextEditingController c, String label, String suf) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: c,
          keyboardType: TextInputType.number,
          decoration: InputDecoration(
              labelText: label, suffixText: suf, border: const OutlineInputBorder()),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text('Nuevo chequeo'), backgroundColor: const Color(0xFF2FB0C6)),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _num(controller.edad, 'Edad', 'años'),
        const Text('Sexo'),
        Obx(() => SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Mujer')),
                ButtonSegment(value: 1, label: Text('Hombre')),
              ],
              selected: {controller.sexo.value},
              onSelectionChanged: (s) => controller.sexo.value = s.first,
            )),
        const SizedBox(height: 12),
        const Text('Tipo de dolor torácico (0 a 3)'),
        Obx(() => SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('0')),
                ButtonSegment(value: 1, label: Text('1')),
                ButtonSegment(value: 2, label: Text('2')),
                ButtonSegment(value: 3, label: Text('3')),
              ],
              selected: {controller.cp.value},
              onSelectionChanged: (s) => controller.cp.value = s.first,
            )),
        const SizedBox(height: 12),
        _num(controller.presion, 'Presión en reposo', 'mmHg'),
        _num(controller.colesterol, 'Colesterol total', 'mg/dL'),
        _num(controller.frecuencia, 'Frecuencia cardíaca máxima', 'lpm'),
        Obx(() => SwitchListTile(
              title: const Text('Glucosa en ayunas mayor a 120 mg/dL'),
              value: controller.glucosaAlta.value,
              onChanged: (v) => controller.glucosaAlta.value = v,
            )),
        Obx(() => SwitchListTile(
              title: const Text('Angina inducida por ejercicio'),
              value: controller.anginaEjercicio.value,
              onChanged: (v) => controller.anginaEjercicio.value = v,
            )),
        const SizedBox(height: 16),
        Obx(() => SizedBox(
              height: 48,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFC21A)),
                onPressed: controller.enviando.value ? null : controller.enviar,
                child: controller.enviando.value
                    ? const CircularProgressIndicator()
                    : const Text('Calcular riesgo', style: TextStyle(color: Colors.white)),
              ),
            )),
      ]),
    );
  }
}

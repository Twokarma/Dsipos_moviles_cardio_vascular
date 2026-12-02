import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/perfil_controller.dart';

class PerfilPage extends GetView<PerfilController> {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tu perfil'), backgroundColor: const Color(0xFF2FB0C6)),
      body: ListView(padding: const EdgeInsets.all(24), children: [
        const Text('Con estos datos calculamos tu edad y tu sexo para cada chequeo.'),
        const SizedBox(height: 16),
        TextField(
            controller: controller.aliasCtrl,
            decoration: const InputDecoration(
                labelText: 'Alias (opcional)', border: OutlineInputBorder())),
        const SizedBox(height: 16),
        Obx(() => OutlinedButton.icon(
              icon: const Icon(Icons.cake),
              label: Text(controller.nacimiento.value == null
                  ? 'Fecha de nacimiento'
                  : '${controller.nacimiento.value!.day}/${controller.nacimiento.value!.month}/${controller.nacimiento.value!.year}'),
              onPressed: () => controller.elegirFecha(context),
            )),
        const SizedBox(height: 16),
        Obx(() => SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('Mujer')),
                ButtonSegment(value: 1, label: Text('Hombre')),
              ],
              selected: {controller.sexo.value},
              onSelectionChanged: (s) => controller.sexo.value = s.first,
            )),
        const SizedBox(height: 24),
        Obx(() => ElevatedButton(
              onPressed: controller.cargando.value ? null : controller.guardar,
              child: controller.cargando.value
                  ? const CircularProgressIndicator()
                  : const Text('Guardar y continuar'),
            )),
      ]),
    );
  }
}

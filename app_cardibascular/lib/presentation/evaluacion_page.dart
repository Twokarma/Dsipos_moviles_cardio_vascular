import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/evaluacion_controller.dart';

const _azul = Color(0xFF0A8FBF);

class EvaluacionPage extends GetView<EvaluacionController> {
  const EvaluacionPage({super.key});

  Widget _numero(TextEditingController c, String hint, String sufijo) => TextField(
        controller: c,
        keyboardType: TextInputType.number,
        decoration: InputDecoration(
          hintText: hint,
          suffixText: sufijo,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      );

  @override
  Widget build(BuildContext context) {
    final c = controller;
    return Scaffold(
      backgroundColor: const Color(0xFFF5F8FB),
      appBar: AppBar(
        title: const Text('Nuevo chequeo'),
        backgroundColor: const Color(0xFF2FB0C6),
        foregroundColor: Colors.white,
      ),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        // Edad y sexo vienen del perfil.
        Obx(() => Container(
              margin: const EdgeInsets.only(bottom: 16),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: _azul.withOpacity(0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(children: [
                const Icon(Icons.info_outline, color: _azul),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                      'Usaremos tu edad (${c.sesion.edad ?? '-'} años) y tu sexo '
                      '(${c.sesion.sexoTexto}) de tu perfil. Solo completa estos datos.',
                      style: const TextStyle(fontSize: 13)),
                ),
              ]),
            )),
        _Campo(
          icono: Icons.monitor_heart_outlined,
          titulo: 'Dolor torácico',
          descripcion:
              'Tipo de dolor en el pecho, de 0 a 3, según la valoración de tu médico.',
          hijo: Obx(() => SegmentedButton<int>(
                segments: const [
                  ButtonSegment(value: 0, label: Text('0')),
                  ButtonSegment(value: 1, label: Text('1')),
                  ButtonSegment(value: 2, label: Text('2')),
                  ButtonSegment(value: 3, label: Text('3')),
                ],
                selected: {c.cp.value},
                onSelectionChanged: (s) => c.cp.value = s.first,
              )),
        ),
        _Campo(
          icono: Icons.speed,
          titulo: 'Presión arterial en reposo',
          descripcion: 'El número mayor de tu presión, medido en reposo. Entre 80 y 250.',
          hijo: _numero(c.presion, 'Ej. 120', 'mmHg'),
        ),
        _Campo(
          icono: Icons.bloodtype_outlined,
          titulo: 'Colesterol total',
          descripcion: 'Colesterol total en sangre, de un examen de laboratorio. Entre 100 y 600.',
          hijo: _numero(c.colesterol, 'Ej. 200', 'mg/dL'),
        ),
        _Campo(
          icono: Icons.favorite_border,
          titulo: 'Frecuencia cardíaca máxima',
          descripcion:
              'El pulso más alto que alcanzaste al hacer ejercicio o una prueba de esfuerzo. Entre 60 y 220.',
          hijo: _numero(c.frecuencia, 'Ej. 150', 'lpm'),
        ),
        _Campo(
          icono: Icons.water_drop_outlined,
          titulo: 'Glucosa en ayunas',
          descripcion: 'Actívalo si tu glucosa en ayunas supera los 120 mg/dL.',
          hijo: Obx(() => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(c.glucosaAlta.value ? 'Sí, mayor a 120' : 'No, 120 o menos'),
                value: c.glucosaAlta.value,
                onChanged: (v) => c.glucosaAlta.value = v,
              )),
        ),
        _Campo(
          icono: Icons.directions_run,
          titulo: 'Angina por ejercicio',
          descripcion: 'Dolor u opresión en el pecho que aparece al hacer ejercicio.',
          hijo: Obx(() => SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(c.anginaEjercicio.value ? 'Sí, la he sentido' : 'No'),
                value: c.anginaEjercicio.value,
                onChanged: (v) => c.anginaEjercicio.value = v,
              )),
        ),
        const SizedBox(height: 8),
        Obx(() => SizedBox(
              height: 52,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFFFC21A),
                  foregroundColor: Colors.white,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                ),
                onPressed: c.enviando.value ? null : c.enviar,
                child: c.enviando.value
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5, color: Colors.white))
                    : const Text('Calcular riesgo',
                        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ),
            )),
        const SizedBox(height: 16),
      ]),
    );
  }
}

/// Tarjeta con padding: icono + título, descripción corta y el campo.
class _Campo extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String descripcion;
  final Widget hijo;
  const _Campo(
      {required this.icono,
      required this.titulo,
      required this.descripcion,
      required this.hijo});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
        side: const BorderSide(color: Color(0xFFE3E8EF)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            CircleAvatar(
              radius: 18,
              backgroundColor: _azul.withOpacity(0.1),
              child: Icon(icono, size: 20, color: _azul),
            ),
            const SizedBox(width: 12),
            Expanded(
                child: Text(titulo,
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600))),
          ]),
          const SizedBox(height: 8),
          Text(descripcion, style: const TextStyle(fontSize: 13, color: Colors.black54)),
          const SizedBox(height: 12),
          hijo,
        ]),
      ),
    );
  }
}

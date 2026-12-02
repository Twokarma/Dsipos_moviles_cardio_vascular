import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/perfil_controller.dart';

const _azul = Color(0xFF0A8FBF);

class PerfilPage extends GetView<PerfilController> {
  const PerfilPage({super.key});

  @override
  Widget build(BuildContext context) {
    final c = controller;
    final colorError = Theme.of(context).colorScheme.error;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFFE6F4FA), Colors.white],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Container(
                    width: 72,
                    height: 72,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: LinearGradient(colors: [Color(0xFF3AA7CF), Color(0xFF0369A8)]),
                    ),
                    child: const Icon(Icons.favorite, color: Colors.white, size: 36),
                  ),
                  const SizedBox(height: 16),
                  const Text('Cuéntanos sobre ti',
                      style: TextStyle(
                          fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF0B4F6C))),
                  const SizedBox(height: 6),
                  const Text(
                      'Usamos estos datos para personalizar tus chequeos. Solo te los pedimos una vez.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.black54)),
                  const SizedBox(height: 24),
                  Card(
                    elevation: 4,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                    child: Padding(
                      padding: const EdgeInsets.all(24),
                      child: Form(
                        key: c.formKey,
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          TextFormField(
                            controller: c.nombreCtrl,
                            textCapitalization: TextCapitalization.words,
                            decoration: InputDecoration(
                              labelText: 'Nombre',
                              prefixIcon: const Icon(Icons.person_outline),
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
                            ),
                            validator: (v) =>
                                (v == null || v.trim().length < 2) ? 'Escribe tu nombre' : null,
                          ),
                          const SizedBox(height: 18),
                          Obx(() => InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap: () => c.elegirFecha(context),
                                child: InputDecorator(
                                  decoration: InputDecoration(
                                    labelText: 'Fecha de nacimiento',
                                    prefixIcon: const Icon(Icons.cake_outlined),
                                    errorText: c.errorFecha.value,
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(14)),
                                  ),
                                  child: Text(
                                    c.nacimiento.value == null
                                        ? 'Toca para elegir'
                                        : c.fechaTexto,
                                    style: TextStyle(
                                        fontSize: 16,
                                        color: c.nacimiento.value == null
                                            ? Colors.black45
                                            : Colors.black87),
                                  ),
                                ),
                              )),
                          const SizedBox(height: 18),
                          const Text('Sexo', style: TextStyle(color: Colors.black54)),
                          const SizedBox(height: 8),
                          Obx(() => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                                Row(children: [
                                  Expanded(
                                      child: _OpcionSexo(
                                          icono: Icons.female,
                                          texto: 'Mujer',
                                          activo: c.sexo.value == 0,
                                          onTap: () {
                                            c.sexo.value = 0;
                                            c.errorSexo.value = null;
                                          })),
                                  const SizedBox(width: 12),
                                  Expanded(
                                      child: _OpcionSexo(
                                          icono: Icons.male,
                                          texto: 'Hombre',
                                          activo: c.sexo.value == 1,
                                          onTap: () {
                                            c.sexo.value = 1;
                                            c.errorSexo.value = null;
                                          })),
                                ]),
                                if (c.errorSexo.value != null)
                                  Padding(
                                    padding: const EdgeInsets.only(top: 6, left: 12),
                                    child: Text(c.errorSexo.value!,
                                        style: TextStyle(color: colorError, fontSize: 12)),
                                  ),
                              ])),
                          const SizedBox(height: 24),
                          Obx(() => SizedBox(
                                width: double.infinity,
                                height: 52,
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: _azul,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(14)),
                                  ),
                                  onPressed: c.cargando.value ? null : c.guardar,
                                  child: c.cargando.value
                                      ? const SizedBox(
                                          width: 22,
                                          height: 22,
                                          child: CircularProgressIndicator(
                                              strokeWidth: 2.5, color: Colors.white))
                                      : const Text('Guardar y continuar',
                                          style: TextStyle(
                                              fontSize: 16, fontWeight: FontWeight.w600)),
                                ),
                              )),
                        ]),
                      ),
                    ),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _OpcionSexo extends StatelessWidget {
  final IconData icono;
  final String texto;
  final bool activo;
  final VoidCallback onTap;
  const _OpcionSexo(
      {required this.icono, required this.texto, required this.activo, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: activo ? _azul.withOpacity(0.12) : Colors.white,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: activo ? _azul : Colors.black26, width: activo ? 2 : 1),
        ),
        child: Column(children: [
          Icon(icono, size: 28, color: activo ? _azul : Colors.black45),
          const SizedBox(height: 4),
          Text(texto,
              style: TextStyle(
                  fontWeight: activo ? FontWeight.bold : FontWeight.normal,
                  color: activo ? _azul : Colors.black54)),
        ]),
      ),
    );
  }
}

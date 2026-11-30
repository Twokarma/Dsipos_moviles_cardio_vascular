import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/home_controller.dart';
import '../application/routes/app_routes.dart';
import 'widgets/tarjeta_dato.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Registros'),
        backgroundColor: const Color(0xFF2FB0C6),
        foregroundColor: Colors.white,
      ),
      body: Column(children: [
        Obx(() => Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              TarjetaDato(
                  icono: Icons.calendar_month,
                  valor: '${controller.registros.length}',
                  etiqueta: 'Registros'),
              TarjetaDato(
                  icono: Icons.attach_money,
                  valor: '\$${controller.total.toStringAsFixed(0)}',
                  etiqueta: 'Total'),
              TarjetaDato(
                  icono: Icons.check_circle,
                  valor: '${controller.porcentaje}%',
                  etiqueta: 'Completado'),
            ])),
        Expanded(
          child: Obx(() => ListView.builder(
                itemCount: controller.registros.length,
                itemBuilder: (_, i) {
                  final r = controller.registros[i];
                  return Dismissible(
                    key: ValueKey(r.id),
                    onDismissed: (_) => controller.eliminar(r.id),
                    child: ListTile(
                      leading: const CircleAvatar(
                          backgroundColor: Color(0xFF2FB0C6),
                          child: Icon(Icons.receipt_long, color: Colors.white)),
                      title: Text(r.nombre),
                      subtitle: Text('${r.fecha.day}/${r.fecha.month}/${r.fecha.year}'),
                      trailing: Text('\$${r.monto.toStringAsFixed(0)}',
                          style: const TextStyle(fontSize: 18, color: Color(0xFF2FB0C6))),
                    ),
                  );
                },
              )),
        ),
        Obx(() => controller.sincronizado.value
            ? const Chip(avatar: Icon(Icons.cloud_done), label: Text('Sincronizado con Drive'))
            : const SizedBox()),
      ]),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFC21A),
        onPressed: _dialogoNuevo,
        child: const Icon(Icons.add, color: Colors.white),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        onTap: (i) {
          if (i == 1) Get.toNamed(Routes.graficas);
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Inicio'),
          BottomNavigationBarItem(icon: Icon(Icons.show_chart), label: 'Gráficas'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Perfil'),
        ],
      ),
    );
  }

  void _dialogoNuevo() {
    final nombre = TextEditingController();
    final monto = TextEditingController();
    Get.defaultDialog(
      title: 'Nuevo registro',
      content: Column(children: [
        TextField(controller: nombre, decoration: const InputDecoration(labelText: 'Nombre')),
        TextField(
            controller: monto,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Monto')),
      ]),
      textConfirm: 'Guardar',
      onConfirm: () {
        final m = double.tryParse(monto.text);
        if (nombre.text.isNotEmpty && m != null) {
          controller.agregar(nombre.text, m);
          Get.back();
        }
      },
    );
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/home_controller.dart';
import '../application/controllers/sesion_controller.dart';
import '../application/routes/app_routes.dart';
import 'widgets/chip_categoria.dart';
import 'widgets/skeleton.dart';
import 'widgets/tarjeta_dato.dart';

class HomePage extends GetView<HomeController> {
  const HomePage({super.key});

  SesionController get sesion => Get.find<SesionController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Obx(() => Text(
            sesion.alias.value.isEmpty ? 'CardioPulse' : 'Hola, ${sesion.alias.value}')),
        backgroundColor: const Color(0xFF2FB0C6),
        foregroundColor: Colors.white,
        actions: [
          IconButton(icon: const Icon(Icons.logout), onPressed: controller.cerrarSesion),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: controller.cargar,
        child: Obx(() {
          final r = controller.reciente;
          final cargandoInicial = controller.cargando.value && controller.registros.isEmpty;
          return ListView(children: [
            Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              TarjetaDato(
                  icono: Icons.event_note,
                  valor: '${controller.registros.length}',
                  etiqueta: 'Chequeos'),
              TarjetaDato(
                  icono: Icons.favorite,
                  colorIcono: Colors.red,
                  valor: r == null ? '—' : '${r.porcentaje}%',
                  etiqueta: 'Último riesgo'),
              TarjetaDato(
                  icono: Icons.flag,
                  colorIcono: r == null ? Colors.grey : colorCategoria(r.categoria),
                  valor: r == null || r.categoria.isEmpty ? '—' : r.categoria,
                  etiqueta: 'Categoría'),
            ]),
            if (cargandoInicial) const SkeletonLista(items: 6),
            if (controller.registros.isEmpty && !controller.cargando.value)
              const Padding(
                  padding: EdgeInsets.all(32),
                  child: Center(
                      child: Text('Aún no tienes chequeos. Toca + para hacer el primero.'))),
            for (final e in controller.registros)
              ListTile(
                leading: CircleAvatar(
                    backgroundColor: colorCategoria(e.categoria),
                    child: Text('${e.porcentaje}', style: const TextStyle(color: Colors.white))),
                title: Text('Riesgo ${e.categoria}'),
                subtitle: Text('${e.fecha.day}/${e.fecha.month}/${e.fecha.year}'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () {
                  controller.ultimo.value = e;
                  Get.toNamed(Routes.resultado);
                },
              ),
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                  'Herramienta educativa y preventiva. No sustituye el diagnóstico de un cardiólogo.',
                  style: TextStyle(fontSize: 12, color: Colors.grey)),
            ),
          ]);
        }),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: const Color(0xFFFFC21A),
        onPressed: () => Get.toNamed(Routes.evaluacion),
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
        ],
      ),
    );
  }
}

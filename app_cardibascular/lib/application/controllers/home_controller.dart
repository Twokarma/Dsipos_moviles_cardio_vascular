import 'package:get/get.dart';
import '../../data/repositories/registro_repository.dart';
import '../../models/registro_model.dart';

class HomeController extends GetxController {
  final _repo = Get.find<RegistroRepository>();

  final registros = <RegistroModel>[].obs;
  final sincronizado = false.obs;

  double get total => registros.fold(0, (s, r) => s + r.monto);
  int get porcentaje => registros.isEmpty
      ? 0
      : (registros.where((r) => r.cumplido).length * 100 / registros.length).round();

  @override
  void onInit() {
    super.onInit();
    registros.assignAll(_repo.leerLocal());
    cargarDeDrive();
  }

  Future<void> cargarDeDrive() async {
    try {
      final remotos = await _repo.traerDeDrive();
      if (remotos != null && remotos.isNotEmpty) {
        registros.assignAll(remotos);
        await _repo.guardarLocal(registros);
        sincronizado.value = true;
      }
    } catch (_) {}
  }

  Future<void> agregar(String nombre, double monto, {bool cumplido = true}) async {
    registros.add(RegistroModel(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      nombre: nombre,
      monto: monto,
      fecha: DateTime.now(),
      cumplido: cumplido,
    ));
    await _guardar();
  }

  Future<void> eliminar(String id) async {
    registros.removeWhere((r) => r.id == id);
    await _guardar();
  }

  Future<void> _guardar() async {
    await _repo.guardarLocal(registros);
    sincronizado.value = await _repo.sincronizar(registros);
  }
}

import 'package:get/get.dart';
import '../../data/repositories/registro_repository.dart';
import '../../data/services/auth_service.dart';
import '../../models/registro_model.dart';
import '../routes/app_routes.dart';
import 'sesion_controller.dart';

class HomeController extends GetxController {
  final _repo = Get.find<RegistroRepository>();
  final _sesion = Get.find<SesionController>();

  final registros = <RegistroModel>[].obs; // más reciente primero
  final ultimo = Rxn<RegistroModel>(); // el que muestra la pantalla de resultado
  final cargando = false.obs;

  RegistroModel? get reciente => registros.isEmpty ? null : registros.first;

  Future<void> cargar() async {
    final id = _sesion.perfilId.value;
    if (id == null) return;
    cargando.value = true;
    final r = await _sesion.conConsentimiento(() => _repo.historial(id));
    if (r != null) {
      r.sort((a, b) => b.fecha.compareTo(a.fecha));
      registros.assignAll(r);
    }
    cargando.value = false;
  }

  Future<RegistroModel?> evaluar(Map<String, dynamic> datos) async {
    final id = _sesion.perfilId.value;
    if (id == null) return null;
    cargando.value = true;
    final r = await _sesion.conConsentimiento(() => _repo.evaluar(datos, id));
    if (r != null) {
      await cargar();
      // Si la respuesta no trae resultado completo, usa el más reciente del historial.
      ultimo.value = (r.categoria.isNotEmpty || reciente == null) ? r : reciente;
    }
    cargando.value = false;
    return r;
  }

  Future<void> cerrarSesion() async {
    await Get.find<AuthService>().logout();
    _sesion.perfilId.value = null;
    registros.clear();
    ultimo.value = null;
    Get.offAllNamed(Routes.login);
  }
}

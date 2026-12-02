import 'package:get/get.dart';
import 'package:printing/printing.dart';
import '../../data/repositories/registro_repository.dart';
import '../../data/services/pdf_service.dart';
import 'home_controller.dart';
import 'sesion_controller.dart';

class GraficasController extends GetxController {
  final _repo = Get.find<RegistroRepository>();
  final _sesion = Get.find<SesionController>();

  /// 0 = Semana, 1 = Mes, 2 = Año
  final periodo = 0.obs;
  static const _dias = [7, 30, 365];

  final serie = <double>[].obs; // probabilidades 0..1, de más antigua a más reciente
  final distribucion = <String, int>{}.obs;
  final cargando = false.obs;
  final generandoPdf = false.obs;

  double get ultimo => serie.isEmpty ? 0 : serie.last;

  @override
  void onInit() {
    super.onInit();
    cargar();
  }

  Future<void> cargar() async {
    final id = _sesion.perfilId.value;
    if (id == null) return;
    cargando.value = true;
    final desde = DateTime.now().subtract(Duration(days: _dias[periodo.value]));
    final r = await _sesion.conConsentimiento(() => _repo.riesgo(id, desde: desde));
    if (r != null) serie.assignAll(r.length > 8 ? r.sublist(r.length - 8) : r);
    final d = await _sesion.conConsentimiento(() => _repo.distribucion(id, desde: desde));
    if (d != null) distribucion.assignAll(d);
    cargando.value = false;
  }

  void cambiarPeriodo(int i) {
    periodo.value = i;
    cargar();
  }

  /// Genera el PDF con todos los registros y abre el menú de compartir/guardar.
  Future<void> descargarPdf() async {
    final registros = Get.find<HomeController>().registros.toList();
    if (registros.isEmpty) {
      Get.snackbar('Sin registros', 'Aún no tienes chequeos para exportar');
      return;
    }
    generandoPdf.value = true;
    try {
      final bytes = await PdfService.generar(
        alias: _sesion.alias.value,
        edad: _sesion.edad,
        sexo: _sesion.sexoTexto,
        registros: registros,
      );
      await Printing.sharePdf(bytes: bytes, filename: 'cardiopulse_registros.pdf');
    } catch (_) {
      Get.snackbar('Error', 'No se pudo generar el PDF');
    } finally {
      generandoPdf.value = false;
    }
  }
}

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import 'home_controller.dart';

/// Formulario de las 8 variables del chequeo (rangos del contrato de la API).
class EvaluacionController extends GetxController {
  final edad = TextEditingController();
  final presion = TextEditingController();
  final colesterol = TextEditingController();
  final frecuencia = TextEditingController();
  final sexo = 1.obs; // 1 hombre, 0 mujer
  final cp = 0.obs; // 0..3
  final glucosaAlta = false.obs; // fbs
  final anginaEjercicio = false.obs; // exang
  final enviando = false.obs;

  int? _entero(TextEditingController c, String nombre, int min, int max) {
    final v = int.tryParse(c.text.trim());
    if (v == null || v < min || v > max) {
      Get.snackbar('Revisa $nombre', 'Debe ser un número entre $min y $max');
      return null;
    }
    return v;
  }

  Future<void> enviar() async {
    final age = _entero(edad, 'la edad', 18, 100);
    if (age == null) return;
    final trestbps = _entero(presion, 'la presión', 80, 250);
    if (trestbps == null) return;
    final chol = _entero(colesterol, 'el colesterol', 100, 600);
    if (chol == null) return;
    final thalach = _entero(frecuencia, 'la frecuencia cardíaca', 60, 220);
    if (thalach == null) return;

    enviando.value = true;
    final r = await Get.find<HomeController>().evaluar({
      'age': age,
      'sex': sexo.value,
      'cp': cp.value,
      'trestbps': trestbps,
      'chol': chol,
      'fbs': glucosaAlta.value ? 1 : 0,
      'thalach': thalach,
      'exang': anginaEjercicio.value ? 1 : 0,
    });
    enviando.value = false;
    if (r != null) Get.offNamed(Routes.resultado);
  }

  @override
  void onClose() {
    edad.dispose();
    presion.dispose();
    colesterol.dispose();
    frecuencia.dispose();
    super.onClose();
  }
}

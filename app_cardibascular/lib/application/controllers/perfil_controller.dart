import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../routes/app_routes.dart';
import 'home_controller.dart';
import 'sesion_controller.dart';

class PerfilController extends GetxController {
  final aliasCtrl = TextEditingController();
  final nacimiento = Rxn<DateTime>();
  final sexo = 1.obs; // 1 hombre, 0 mujer
  final cargando = false.obs;

  Future<void> elegirFecha(BuildContext context) async {
    final f = await showDatePicker(
      context: context,
      initialDate: nacimiento.value ?? DateTime(1990),
      firstDate: DateTime(1900),
      lastDate: DateTime.now(),
    );
    if (f != null) nacimiento.value = f;
  }

  Future<void> guardar() async {
    if (nacimiento.value == null) {
      Get.snackbar('Falta un dato', 'Elige tu fecha de nacimiento');
      return;
    }
    cargando.value = true;
    final ok = await Get.find<SesionController>()
        .crearPerfil(aliasCtrl.text.trim(), nacimiento.value!, sexo.value);
    cargando.value = false;
    if (ok) {
      await Get.find<HomeController>().cargar();
      Get.offAllNamed(Routes.home);
    }
  }

  @override
  void onClose() {
    aliasCtrl.dispose();
    super.onClose();
  }
}

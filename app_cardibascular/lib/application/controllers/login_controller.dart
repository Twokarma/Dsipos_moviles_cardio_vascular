import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../routes/app_routes.dart';

class LoginController extends GetxController {
  final _auth = Get.find<AuthService>();
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final cargando = false.obs;

  void entrar() =>
      Get.snackbar('Aviso', 'La cuenta se maneja con Google. Usa "Continuar con Google".');

  Future<void> entrarConGoogle() async {
    cargando.value = true;
    try {
      if (!await _auth.loginGoogle()) {
        Get.snackbar('Error', _auth.ultimoError ?? 'Inicio de sesión cancelado');
        return;
      }
      // La pantalla de carga busca el perfil y decide: crear perfil o ir al inicio.
      Get.offAllNamed(Routes.cargando);
    } finally {
      cargando.value = false;
    }
  }

  @override
  void onClose() {
    correoCtrl.dispose();
    passCtrl.dispose();
    super.onClose();
  }
}

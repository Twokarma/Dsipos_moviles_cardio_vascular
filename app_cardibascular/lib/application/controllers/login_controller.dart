import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../routes/app_routes.dart';
import 'home_controller.dart';
import 'sesion_controller.dart';


import 'package:flutter_dotenv/flutter_dotenv.dart';
class LoginController extends GetxController {
  final _auth = Get.find<AuthService>();
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final cargando = false.obs;

  void entrar() =>
      Get.snackbar('Aviso', 'La cuenta se maneja con Google. Usa "Continuar con Google".');

  Future<void> entrarConGoogle() async {
    final id = dotenv.env['GOOGLE_SERVER_CLIENT_ID'] ?? 'NULO';
Get.snackbar('Debug', 'ID: ${id.length > 16 ? id.substring(0, 16) : id}');
    cargando.value = true;
    try {
      if (!await _auth.loginGoogle()) {
       Get.snackbar('Error', _auth.ultimoError ?? 'Inicio de sesión cancelado');
        return;
      }
      if (await Get.find<SesionController>().iniciar()) {
        await Get.find<HomeController>().cargar();
        Get.offAllNamed(Routes.home);
      } else {
        Get.offAllNamed(Routes.perfil);
      }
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

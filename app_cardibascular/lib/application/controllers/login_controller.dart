import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/services/auth_service.dart';
import '../routes/app_routes.dart';

class LoginController extends GetxController {
  final _auth = Get.find<AuthService>();
  final correoCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  final cargando = false.obs;

  Future<void> entrar() async {
    cargando.value = true;
    final ok = await _auth.loginCorreo(correoCtrl.text.trim(), passCtrl.text);
    cargando.value = false;
    ok ? Get.offAllNamed(Routes.home)
       : Get.snackbar('Error', 'Correo o contraseña inválidos');
  }

  Future<void> entrarConGoogle() async {
    cargando.value = true;
    final ok = await _auth.loginGoogle();
    cargando.value = false;
    ok ? Get.offAllNamed(Routes.home)
       : Get.snackbar('Error', 'No se pudo iniciar con Google');
  }

  @override
  void onClose() {
    correoCtrl.dispose();
    passCtrl.dispose();
    super.onClose();
  }
}

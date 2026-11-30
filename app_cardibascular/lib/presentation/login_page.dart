import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../application/controllers/login_controller.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            height: 260,
            width: double.infinity,
            decoration: const BoxDecoration(
              gradient: LinearGradient(colors: [Color(0xFF3AA7CF), Color(0xFF0369A8)]),
            ),
            child: const Column(mainAxisAlignment: MainAxisAlignment.center, children: [
              CircleAvatar(
                  radius: 32,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.wb_sunny, color: Color(0xFFFFD60A), size: 36)),
              SizedBox(height: 16),
              Text('Iniciar sesión',
                  style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold)),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(children: [
              TextField(
                controller: controller.correoCtrl,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(
                    labelText: 'Correo electrónico',
                    prefixIcon: Icon(Icons.mail),
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: controller.passCtrl,
                obscureText: true,
                decoration: const InputDecoration(
                    labelText: 'Contraseña',
                    prefixIcon: Icon(Icons.lock),
                    border: OutlineInputBorder()),
              ),
              const SizedBox(height: 24),
              Obx(() => SizedBox(
                    width: double.infinity,
                    height: 48,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFFD60A)),
                      onPressed: controller.cargando.value ? null : controller.entrar,
                      child: controller.cargando.value
                          ? const CircularProgressIndicator()
                          : const Text('Entrar',
                              style: TextStyle(
                                  color: Color(0xFF0369A8), fontWeight: FontWeight.bold)),
                    ),
                  )),
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                height: 48,
                child: OutlinedButton.icon(
                  onPressed: controller.entrarConGoogle,
                  icon: const Icon(Icons.g_mobiledata, size: 32),
                  label: const Text('Continuar con Google'),
                ),
              ),
              TextButton(onPressed: () {}, child: const Text('¿Olvidaste tu contraseña?')),
            ]),
          ),
        ]),
      ),
    );
  }
}

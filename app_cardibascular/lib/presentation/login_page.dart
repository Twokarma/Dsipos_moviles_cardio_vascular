import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../application/controllers/login_controller.dart';
import 'theme/app_theme.dart';

class LoginPage extends GetView<LoginController> {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: SystemUiOverlayStyle.dark.copyWith(statusBarColor: Colors.transparent),
      child: Scaffold(
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 420),
                child: Column(mainAxisSize: MainAxisSize.min, children: [
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                          color: AppColors.carbon, borderRadius: BorderRadius.circular(11)),
                      child: const Icon(Icons.favorite, color: AppColors.naranja, size: 20),
                    ),
                    const SizedBox(width: 10),
                    const Text('CardioPulse',
                        style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  ]),
                  const SizedBox(height: 28),
                  const _Portada(),
                  const SizedBox(height: 28),
                  const Text('Conoce cómo está tu corazón.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 32, fontWeight: FontWeight.w800, height: 1.05)),
                  const SizedBox(height: 12),
                  Text(
                      'Calcula tu riesgo cardiovascular con un chequeo rutinario y sigue cómo evoluciona.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 15, color: AppColors.carbon.withOpacity(0.7))),
                  const SizedBox(height: 28),
                  Obx(() => SizedBox(
                        width: double.infinity,
                        child: ElevatedButton.icon(
                          onPressed: controller.cargando.value ? null : controller.entrarConGoogle,
                          icon: controller.cargando.value
                              ? const SizedBox(
                                  width: 20,
                                  height: 20,
                                  child: CircularProgressIndicator(
                                      strokeWidth: 2.5, color: Colors.white))
                              : const Icon(Icons.login),
                          label: const Text('Continuar con Google'),
                        ),
                      )),
                  const SizedBox(height: 16),
                  Text(
                      'Herramienta educativa y preventiva. No sustituye el diagnóstico de un cardiólogo.',
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 12, color: AppColors.carbon.withOpacity(0.6))),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Tarjeta oscura con anillos concéntricos y el corazón, como la portada de la referencia.
class _Portada extends StatelessWidget {
  const _Portada();

  Widget _anillo(double d) => Container(
        width: d,
        height: d,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.textoClaro.withOpacity(0.12), width: 1.5),
        ),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      width: double.infinity,
      decoration:
          BoxDecoration(color: AppColors.carbon, borderRadius: BorderRadius.circular(32)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(32),
        child: Stack(alignment: Alignment.center, children: [
          _anillo(260),
          _anillo(200),
          _anillo(140),
          const Icon(Icons.favorite, color: AppColors.naranja, size: 72),
        ]),
      ),
    );
  }
}

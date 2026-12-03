import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../application/controllers/home_controller.dart';
import '../../application/controllers/sesion_controller.dart';
import '../../data/services/auth_service.dart';
import '../theme/app_theme.dart';

/// Menú lateral con la información del usuario y la opción de cambiar de cuenta.
class MenuUsuario extends StatelessWidget {
  const MenuUsuario({super.key});

  @override
  Widget build(BuildContext context) {
    final sesion = Get.find<SesionController>();
    final auth = Get.find<AuthService>();
    final home = Get.find<HomeController>();

    return Drawer(
      backgroundColor: AppColors.carbon,
      shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.horizontal(left: Radius.circular(28))),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 16, 24, 24),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Row(children: [
              const Expanded(
                child: Text('Tu perfil',
                    style: TextStyle(
                        fontSize: 28, fontWeight: FontWeight.w800, color: AppColors.textoClaro)),
              ),
              IconButton(
                icon: const Icon(Icons.close, color: AppColors.textoClaro),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ]),
            Text('Tu información y tu cuenta:',
                style: TextStyle(color: AppColors.textoClaro.withOpacity(0.7))),
            const SizedBox(height: 24),
            Obx(() {
              final u = auth.usuario.value;
              final nombre = sesion.alias.value.isEmpty ? 'Usuario' : sesion.alias.value;
              final foto = u?.photoUrl;
              return Row(children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor: AppColors.naranja,
                  backgroundImage: foto != null ? NetworkImage(foto) : null,
                  child: foto == null
                      ? Text(nombre[0].toUpperCase(),
                          style: const TextStyle(
                              color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800))
                      : null,
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(nombre,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.w700,
                            color: AppColors.textoClaro)),
                    if (u != null)
                      Text(u.email,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                              fontSize: 13, color: AppColors.textoClaro.withOpacity(0.65))),
                  ]),
                ),
              ]);
            }),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Obx(() {
                  final nac = sesion.nacimiento.value;
                  final edad = sesion.edad;
                  return Column(children: [
                    _Fila(
                        icono: Icons.cake_outlined,
                        titulo: 'Edad',
                        valor: edad == null ? '—' : '$edad años'),
                    _Fila(
                        icono: Icons.calendar_month_outlined,
                        titulo: 'Fecha de nacimiento',
                        valor: nac == null ? '—' : Fmt.fechaLarga(nac)),
                    _Fila(
                        icono: Icons.person_outline,
                        titulo: 'Sexo',
                        valor: sesion.sexoTexto.isEmpty ? '—' : sesion.sexoTexto),
                  ]);
                }),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.of(context).pop();
                  home.cambiarCuenta();
                },
                icon: const Icon(Icons.switch_account),
                label: const Text('Cambiar cuenta de Google'),
              ),
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              height: 52,
              child: OutlinedButton(
                style: OutlinedButton.styleFrom(
                  foregroundColor: AppColors.textoClaro,
                  side: BorderSide(color: AppColors.textoClaro.withOpacity(0.4)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                onPressed: () {
                  Navigator.of(context).pop();
                  home.cerrarSesion();
                },
                child: const Text('Cerrar sesión'),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

class _Fila extends StatelessWidget {
  final IconData icono;
  final String titulo;
  final String valor;
  const _Fila({required this.icono, required this.titulo, required this.valor});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14),
      decoration: BoxDecoration(
          border: Border(
              bottom: BorderSide(color: AppColors.textoClaro.withOpacity(0.12)))),
      child: Row(children: [
        Icon(icono, color: AppColors.naranja, size: 22),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(titulo,
                style: TextStyle(fontSize: 12, color: AppColors.textoClaro.withOpacity(0.6))),
            const SizedBox(height: 2),
            Text(valor,
                style: const TextStyle(
                    fontSize: 16, fontWeight: FontWeight.w600, color: AppColors.textoClaro)),
          ]),
        ),
      ]),
    );
  }
}

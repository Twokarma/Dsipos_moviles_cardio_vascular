import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../data/repositories/registro_repository.dart';
import '../../data/services/api_service.dart';

/// Guarda el perfil activo (solo el id, en memoria) y maneja el 403 de consentimiento.
class SesionController extends GetxController {
  final _repo = Get.find<RegistroRepository>();
  final perfilId = RxnString();

  /// Busca perfiles de la cuenta. true = ya existe uno.
  Future<bool> iniciar() async {
    final r = await conConsentimiento(() => _repo.pull());
    final lista = ((r?['perfiles'] as List?) ?? [])
        .where((p) => p is Map && p['eliminado'] != true)
        .toList();
    if (lista.isEmpty) return false;
    perfilId.value = '${lista.first['id']}';
    return true;
  }

  Future<bool> crearPerfil(String? alias, DateTime nacimiento, int sexo) async {
    String dos(int n) => n.toString().padLeft(2, '0');
    final r = await conConsentimiento(() => _repo.crearPerfil(
          alias: (alias == null || alias.isEmpty) ? null : alias,
          fechaNacimiento: '${nacimiento.year}-${dos(nacimiento.month)}-${dos(nacimiento.day)}',
          sexo: sexo,
        ));
    if (r?['id'] == null) return false;
    perfilId.value = '${r!['id']}';
    return true;
  }

  /// Ejecuta [accion]; si la API responde 403 pide el consentimiento y reintenta una vez.
  Future<T?> conConsentimiento<T>(Future<T> Function() accion) async {
    try {
      return await accion();
    } on DioException catch (e) {
      if (e.response?.statusCode != 403) {
        Get.snackbar('Error', ApiService.mensaje(e));
        return null;
      }
      final acepta = await Get.dialog<bool>(AlertDialog(
        title: const Text('Sincronizar tus datos'),
        content: const Text(
            'Para guardar tu historial y usarlo desde varios dispositivos, tus datos de salud '
            'se guardan en el servidor, ligados a tu cuenta. Puedes revocarlo cuando quieras.'),
        actions: [
          TextButton(onPressed: () => Get.back(result: false), child: const Text('No')),
          ElevatedButton(onPressed: () => Get.back(result: true), child: const Text('Acepto')),
        ],
      ));
      if (acepta != true) return null;
      try {
        await _repo.decidirConsentimiento('sincronizacion', true);
        return await accion();
      } catch (e2) {
        Get.snackbar('Error', ApiService.mensaje(e2));
        return null;
      }
    } catch (e) {
      Get.snackbar('Error', ApiService.mensaje(e));
      return null;
    }
  }
}

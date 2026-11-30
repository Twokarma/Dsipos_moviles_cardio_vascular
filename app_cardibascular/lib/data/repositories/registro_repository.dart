import 'dart:convert';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import '../../models/registro_model.dart';
import '../services/drive_service.dart';

class RegistroRepository extends GetxService {
  final _box = GetStorage();
  final _drive = Get.find<DriveService>();
  static const _key = 'registros';

  List<RegistroModel> leerLocal() {
    final raw = _box.read<String>(_key);
    if (raw == null) return [];
    return (jsonDecode(raw) as List).map((e) => RegistroModel.fromJson(e)).toList();
  }

  Future<void> guardarLocal(List<RegistroModel> l) =>
      _box.write(_key, jsonEncode(l.map((e) => e.toJson()).toList()));

  /// Devuelve true si se sincronizó con Drive.
  Future<bool> sincronizar(List<RegistroModel> l) async {
    try {
      return await _drive.subir(jsonEncode(l.map((e) => e.toJson()).toList()));
    } catch (_) {
      return false;
    }
  }

  Future<List<RegistroModel>?> traerDeDrive() async {
    final raw = await _drive.descargar();
    if (raw == null) return null;
    return (jsonDecode(raw) as List).map((e) => RegistroModel.fromJson(e)).toList();
  }
}

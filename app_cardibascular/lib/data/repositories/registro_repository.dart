import 'package:get/get.dart';
import '../../models/registro_model.dart';
import '../services/api_service.dart';

Map<String, dynamic> _mapa(dynamic x) => Map<String, dynamic>.from(x as Map);

/// Todas las llamadas a la API CardioPulse (contrato v0.4.0).
class RegistroRepository extends GetxService {
  final _api = Get.find<ApiService>();

  // ---- cuenta / perfil
  Future<Map<String, dynamic>> pull() async => _mapa(await _api.get('/v1/sync/pull'));

  Future<Map<String, dynamic>> crearPerfil({
    String? alias,
    required String fechaNacimiento, // yyyy-MM-dd
    required int sexo, // 1 hombre, 0 mujer
  }) async =>
      _mapa(await _api.post('/v1/perfiles', {
        'alias': alias,
        'fecha_nacimiento': fechaNacimiento,
        'sexo': sexo,
      }));

  // ---- consentimientos
  Future<void> decidirConsentimiento(String tipo, bool aceptado, {String version = '1.0'}) =>
      _api.post('/v1/consentimientos', {'tipo': tipo, 'version': version, 'aceptado': aceptado});

  // ---- evaluaciones
  Future<RegistroModel> evaluar(Map<String, dynamic> chequeo, String perfilId) async =>
      RegistroModel.fromJson(
          _mapa(await _api.post('/v1/evaluaciones', {...chequeo, 'perfil_id': perfilId})));

  Future<List<RegistroModel>> historial(String perfilId) async {
    final r = await _api.get('/v1/historial', query: {'perfil_id': perfilId});
    return (r as List).map((e) => RegistroModel.fromJson(_mapa(e))).toList();
  }

  // ---- gráficas
  Future<List<double>> riesgo(String perfilId, {DateTime? desde}) async {
    final r = await _api.get('/v1/graficas/riesgo', query: {
      'perfil_id': perfilId,
      if (desde != null) 'desde': desde.toUtc().toIso8601String(),
    });
    return (r as List).map<double>((e) {
      final v = e is Map ? (e['probabilidad'] ?? e['riesgo'] ?? e['valor'] ?? 0) : e;
      return (v as num).toDouble();
    }).toList();
  }

  Future<Map<String, int>> distribucion(String perfilId, {DateTime? desde}) async {
    final r = _mapa(await _api.get('/v1/graficas/distribucion', query: {
      'perfil_id': perfilId,
      if (desde != null) 'desde': desde.toUtc().toIso8601String(),
    }));
    final raw = r['distribucion'] is Map ? _mapa(r['distribucion']) : r;
    return {
      for (final e in raw.entries)
        if (e.value is num) e.key: (e.value as num).toInt()
    };
  }

  // ---- consejos (público; reglas locales o Gemini si hay consentimiento)
  Future<List<ConsejoModel>> consejos(List<FactorModel> factores) async {
    final r = _mapa(await _api.post(
        '/v1/advice', {'factores': factores.map((f) => f.paraConsejos()).toList()}));
    return ((r['items'] as List?) ?? [])
        .map((e) => ConsejoModel('${e['area']}', '${e['texto']}'))
        .toList();
  }
}

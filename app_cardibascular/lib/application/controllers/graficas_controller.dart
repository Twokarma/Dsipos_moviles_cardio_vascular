import 'package:get/get.dart';
import 'home_controller.dart';

class GraficasController extends GetxController {
  final _home = Get.find<HomeController>();

  /// 0 = Semana, 1 = Mes, 2 = Año
  final periodo = 0.obs;
  static const _dias = [7, 30, 365];

  int get cumplidos => _home.registros.where((r) => r.cumplido).length;
  int get incumplidos => _home.registros.length - cumplidos;
  double get porcentaje =>
      _home.registros.isEmpty ? 0 : cumplidos / _home.registros.length;

  /// 6 puntos: % de cumplimiento por bucket (de más antiguo a más reciente).
  List<double> get serie {
    final ahora = DateTime.now();
    final d = _dias[periodo.value];
    return List.generate(6, (i) {
      final fin = ahora.subtract(Duration(days: d * (5 - i)));
      final ini = fin.subtract(Duration(days: d));
      final lista = _home.registros
          .where((r) => r.fecha.isAfter(ini) && !r.fecha.isAfter(fin))
          .toList();
      if (lista.isEmpty) return 0.0;
      return lista.where((r) => r.cumplido).length / lista.length;
    });
  }

  String get etiqueta => ['Sem', 'Mes', 'Año'][periodo.value];

  void cambiarPeriodo(int i) => periodo.value = i;
}

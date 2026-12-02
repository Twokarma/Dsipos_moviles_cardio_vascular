import 'package:get/get.dart';
import '../../presentation/cargando_page.dart';
import '../../presentation/evaluacion_page.dart';
import '../../presentation/graficas_page.dart';
import '../../presentation/home.dart';
import '../../presentation/login_page.dart';
import '../../presentation/perfil_page.dart';
import '../../presentation/resultado_page.dart';
import '../controllers/cargando_controller.dart';
import '../controllers/evaluacion_controller.dart';
import '../controllers/graficas_controller.dart';
import '../controllers/login_controller.dart';
import '../controllers/perfil_controller.dart';
import '../controllers/resultado_controller.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
        name: Routes.login,
        page: () => const LoginPage(),
        binding: BindingsBuilder(() => Get.lazyPut(() => LoginController()))),
    // Get.put (no lazyPut) para que el controlador arranque aunque la página no lo use.
    GetPage(
        name: Routes.cargando,
        page: () => const CargandoPage(),
        binding: BindingsBuilder(() => Get.put(CargandoController()))),
    GetPage(
        name: Routes.perfil,
        page: () => const PerfilPage(),
        binding: BindingsBuilder(() => Get.lazyPut(() => PerfilController()))),
    GetPage(name: Routes.home, page: () => const HomePage()),
    GetPage(
        name: Routes.evaluacion,
        page: () => const EvaluacionPage(),
        binding: BindingsBuilder(() => Get.lazyPut(() => EvaluacionController()))),
    GetPage(
        name: Routes.resultado,
        page: () => const ResultadoPage(),
        binding: BindingsBuilder(() => Get.lazyPut(() => ResultadoController()))),
    GetPage(
        name: Routes.graficas,
        page: () => const GraficasPage(),
        binding: BindingsBuilder(() => Get.lazyPut(() => GraficasController()))),
  ];
}

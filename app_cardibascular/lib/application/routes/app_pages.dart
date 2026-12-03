import 'package:get/get.dart';
import '../../presentation/cargando_page.dart';
import '../../presentation/evaluacion_page.dart';
import '../../presentation/graficas_page.dart';
import '../../presentation/home.dart';
import '../../presentation/login_page.dart';
import '../../presentation/perfil_page.dart';
import '../../presentation/resultado_page.dart';
import '../../presentation/widgets/skeleton.dart';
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
    // Esta pantalla ya es un skeleton completo (transición tras el login o el perfil).
    GetPage(
        name: Routes.cargando,
        page: () => const CargandoPage(),
        binding: BindingsBuilder(() => Get.put(CargandoController()))),
    GetPage(
        name: Routes.perfil,
        page: () => const PerfilPage(),
        binding: BindingsBuilder(() => Get.lazyPut(() => PerfilController()))),
    // Viene de la pantalla de carga, que ya muestra el skeleton.
    GetPage(name: Routes.home, page: () => const HomePage()),
    // Pantallas que se abren desde otra: skeleton al entrar.
    GetPage(
        name: Routes.evaluacion,
        page: () => const ConSkeleton(
            tipo: SkeletonTipo.formulario, child: EvaluacionPage()),
        binding: BindingsBuilder(() => Get.lazyPut(() => EvaluacionController()))),
    GetPage(
        name: Routes.resultado,
        page: () => const ConSkeleton(
            tipo: SkeletonTipo.resultado, child: ResultadoPage()),
        binding: BindingsBuilder(() => Get.lazyPut(() => ResultadoController()))),
    GetPage(
        name: Routes.graficas,
        page: () => const ConSkeleton(
            tipo: SkeletonTipo.graficas, child: GraficasPage()),
        binding: BindingsBuilder(() => Get.lazyPut(() => GraficasController()))),
  ];
}

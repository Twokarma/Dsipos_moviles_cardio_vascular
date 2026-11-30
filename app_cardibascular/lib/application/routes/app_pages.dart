import 'package:get/get.dart';
import '../../presentation/graficas_page.dart';
import '../../presentation/home.dart';
import '../../presentation/login_page.dart';
import '../controllers/graficas_controller.dart';
import '../controllers/login_controller.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    GetPage(
      name: Routes.login,
      page: () => const LoginPage(),
      binding: BindingsBuilder(() => Get.lazyPut(() => LoginController())),
    ),
    GetPage(name: Routes.home, page: () => const HomePage()),
    GetPage(
      name: Routes.graficas,
      page: () => const GraficasPage(),
      binding: BindingsBuilder(() => Get.lazyPut(() => GraficasController())),
    ),
  ];
}

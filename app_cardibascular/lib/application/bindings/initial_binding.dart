import 'package:get/get.dart';
import '../../data/repositories/registro_repository.dart';
import '../../data/services/api_service.dart';
import '../../data/services/auth_service.dart';
import '../controllers/home_controller.dart';
import '../controllers/sesion_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthService(), permanent: true);
    Get.put(ApiService(), permanent: true);
    Get.put(RegistroRepository(), permanent: true);
    Get.put(SesionController(), permanent: true);
    Get.lazyPut(() => HomeController(), fenix: true);
  }
}

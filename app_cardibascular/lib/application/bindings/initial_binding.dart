import 'package:get/get.dart';
import '../../data/repositories/registro_repository.dart';
import '../../data/services/auth_service.dart';
import '../../data/services/drive_service.dart';
import '../controllers/home_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() {
    Get.put(AuthService(), permanent: true);
    Get.put(DriveService(), permanent: true);
    Get.put(RegistroRepository(), permanent: true);
    // HomeController se comparte con Gráficas, por eso es permanente.
    Get.put(HomeController(), permanent: true);
  }
}

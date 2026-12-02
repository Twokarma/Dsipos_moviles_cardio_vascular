import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'application/bindings/initial_binding.dart';
import 'application/routes/app_pages.dart';
import 'application/routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await dotenv.load(fileName: '.env');
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primaryColor: const Color(0xFF0A8FBF)),
      defaultTransition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 350),
      initialBinding: InitialBinding(),
      initialRoute: Routes.login,
      getPages: AppPages.pages,
    );
  }
}

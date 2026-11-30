import 'package:get/get.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;

/// Servicio permanente: vive toda la app.
class AuthService extends GetxService {
  final googleSignIn = GoogleSignIn(scopes: [drive.DriveApi.driveFileScope]);
  final Rxn<GoogleSignInAccount> usuario = Rxn<GoogleSignInAccount>();

  bool get logueado => usuario.value != null;

  Future<bool> loginGoogle() async {
    try {
      usuario.value = await googleSignIn.signIn();
      return usuario.value != null;
    } catch (_) {
      return false;
    }
  }

  /// Placeholder: aquí conectarías tu backend / Firebase.
  Future<bool> loginCorreo(String correo, String pass) async {
    await Future.delayed(const Duration(milliseconds: 600));
    return correo.contains('@') && pass.length >= 6;
  }

  Future<void> logout() async {
    await googleSignIn.signOut();
    usuario.value = null;
  }
}

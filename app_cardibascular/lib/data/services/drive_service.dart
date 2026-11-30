import 'dart:convert';
import 'package:extension_google_sign_in_as_googleapis_auth/extension_google_sign_in_as_googleapis_auth.dart';
import 'package:get/get.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'auth_service.dart';

class DriveService extends GetxService {
  final _auth = Get.find<AuthService>();
  static const _nombreArchivo = 'registros.json';

  Future<drive.DriveApi?> _api() async {
    final client = await _auth.googleSignIn.authenticatedClient();
    return client == null ? null : drive.DriveApi(client);
  }

  Future<String?> _buscarId(drive.DriveApi api) async {
    final res = await api.files.list(q: "name='$_nombreArchivo' and trashed=false");
    return res.files?.isNotEmpty == true ? res.files!.first.id : null;
  }

  Future<bool> subir(String json) async {
    final api = await _api();
    if (api == null) return false;
    final bytes = utf8.encode(json);
    final media = drive.Media(Stream.value(bytes), bytes.length);
    final id = await _buscarId(api);
    if (id == null) {
      await api.files.create(drive.File()..name = _nombreArchivo, uploadMedia: media);
    } else {
      await api.files.update(drive.File(), id, uploadMedia: media);
    }
    return true;
  }

  Future<String?> descargar() async {
    final api = await _api();
    if (api == null) return null;
    final id = await _buscarId(api);
    if (id == null) return null;
    final media = await api.files.get(id,
        downloadOptions: drive.DownloadOptions.fullMedia) as drive.Media;
    return utf8.decoder.bind(media.stream).join();
  }
}

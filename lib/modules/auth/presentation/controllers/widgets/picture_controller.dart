import 'dart:io';

import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

class PictureController extends ControllerEntity {
  PictureController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final AuthCubit _authCubit = getIt<AuthCubit>();

  Future<Directory> _folder() async {
    final base = await getApplicationDocumentsDirectory();

    final dir = Directory(p.join(base.path, 'images'));

    if (!await dir.exists()) await dir.create(recursive: true);

    return dir;
  }

  Future<void> pickPhoto() async {
    final picked = await ImagePicker().pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
      maxWidth: 1920,
    );

    if (picked == null) return;

    final dir = await _folder();

    final name =
        '${DateTime.now().millisecondsSinceEpoch}${p.extension(picked.path)}';

    final photo = await File(picked.path).copy(p.join(dir.path, name));

    _authCubit.setState(img: photo.path);
  }
}

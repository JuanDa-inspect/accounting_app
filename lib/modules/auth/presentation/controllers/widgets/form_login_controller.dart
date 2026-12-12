import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FormLoginController extends ControllerEntity {
  FormLoginController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final AuthCubit _authCubit = getIt<AuthCubit>();
  final FlutterSecureStorage _flutterSecureStorage =
      getIt<FlutterSecureStorage>();

  String formPassword = "";

  Future<ResponseControllerEntity?> login() async {
    overlayShow();

    final password = await _flutterSecureStorage.read(key: 'password');

    if (password != formPassword) {
      overlayHide();

      return ResponseControllerEntity(
        message: 'Contraseña incorrecta',
        status: false,
      );
    }

    final id = await _flutterSecureStorage.read(key: 'user_id');

    final response = await _authCubit.getUser(int.tryParse(id ?? "") ?? 0);

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }

    return null;
  }

  void setPassword(String? value) => formPassword = value ?? "";

  String get password => formPassword;
}

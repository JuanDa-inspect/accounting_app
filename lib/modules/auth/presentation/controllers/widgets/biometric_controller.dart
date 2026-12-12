import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/config/plugins/biometric_plugin.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class BiometricController extends ControllerEntity {
  final BiometricPlugin plugin;
  final void Function(void Function() fn) setState;

  BiometricController(
    super.overlayShow,
    super.overlayHide,
    super.mounted, {
    required this.plugin,
    required this.setState,
  });

  final FlutterSecureStorage _flutterSecureStorage =
      getIt<FlutterSecureStorage>();
  final AuthCubit _authCubit = getIt<AuthCubit>();

  bool _isAvailable = false;

  Future<void> init() async {
    overlayShow();

    final response = await plugin.isAvailable();

    if (!mounted) return;

    overlayHide();

    setState(() {
      _isAvailable = response;
    });
  }

  Future<ResponseControllerEntity?> login() async {
    overlayShow();

    final isLogin = await plugin.authenticate();

    if (!mounted) return null;

    if (!isLogin) {
      overlayHide();

      return ResponseControllerEntity(
        message: 'Ha ocurrido un error',
        status: false,
      );
    }

    final id = await _flutterSecureStorage.read(key: 'user_id');

    final response = await _authCubit.getUser(int.tryParse(id!) ?? 0);

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }

    return null;
  }

  bool get isAvailable => _isAvailable;
}

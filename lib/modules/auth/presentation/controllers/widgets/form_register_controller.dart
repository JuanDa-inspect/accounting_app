import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class FormRegisterController extends ControllerEntity {
  final void Function(void Function() fn) setState;

  FormRegisterController(
    super.overlayShow,
    super.overlayHide,
    super.mounted, {
    required this.setState,
  });

  final AuthCubit _authCubit = getIt<AuthCubit>();
  final FlutterSecureStorage _flutterSecureStorage =
      getIt<FlutterSecureStorage>();

  Map<String, String> _form = {
    'password': '',
    'retry-password': '',
    'key-word': '',
  };

  Future<ResponseControllerEntity?> register() async {
    overlayShow();

    final response = await _authCubit.createUser();

    if (!mounted) return null;

    overlayHide();

    if (!response.status) {
      return ResponseControllerEntity(
        message: response.message,
        status: response.status,
      );
    }

    await _saveSecureInformation(
      id: response.data.toString(),
      password: _form['password']!,
      keyWord: _form['key-word']!,
    );

    return null;
  }

  Future<void> _saveSecureInformation({
    required String id,
    required String password,
    required String keyWord,
  }) async {
    await _flutterSecureStorage.write(key: 'user_id', value: id);
    await _flutterSecureStorage.write(key: 'password', value: password);
    await _flutterSecureStorage.write(key: 'key_word', value: keyWord);
  }

  void setForm(String key, String? value) {
    setState(() {
      _form[key] = value ?? "";
    });
  }

  void dispose() {
    _form = {
      'password': '',
      'retry-passowrd': '',
      'key-word': '',
    };
  }

  String get password => _form['password']!;
  String get retryPassword => _form['retry-password']!;
  String get keyWord => _form['key-word']!;
}

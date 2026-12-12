import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/config/plugins/shared_preferences_plugin.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';

class FormUpdateController extends ControllerEntity {
  final void Function(void Function() fn) setState;

  FormUpdateController(
    super.overlayShow,
    super.overlayHide,
    super.mounted, {
    required this.setState,
  });

  final AuthCubit _authCubit = getIt<AuthCubit>();

  Map<String, String> _form = {
    'username': '',
    'email': '',
  };

  void initState() {
    _form = {
      'username': _authCubit.state.username,
      'email': _authCubit.state.email,
    };
  }

  Future<ResponseControllerEntity?> update() async {
    overlayShow();

    await _saveInformation();

    final response = await _authCubit.updateUser();

    if (!mounted) return null;

    overlayHide();

    if (response.status) {
      await SharedPreferencesPlugin.setString(
        key: 'avatar',
        value: _authCubit.state.img,
      );
    }

    return ResponseControllerEntity(
      message: response.message,
      status: response.status,
    );
  }

  Future<void> _saveInformation() async {
    overlayShow();

    _authCubit.setState(
      username: _form['username'],
      email: _form['email'],
    );

    if (!mounted) return;

    overlayHide();
  }

  void setForm(String key, String? value) {
    setState(() {
      _form[key] = value ?? "";
    });
  }

  void dispose() {
    _form = {
      'username': '',
      'email': '',
    };
  }

  String get username => _form['username']!;
  String get email => _form['email']!;
}

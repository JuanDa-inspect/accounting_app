import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/auth/auth.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class ValidateRoute {
  final FlutterSecureStorage _flutterSecureStorage =
      getIt<FlutterSecureStorage>();

  final AuthCubit _authCubit = getIt<AuthCubit>();

  Future<bool> validateRegister() async {
    final userId = await _flutterSecureStorage.read(key: 'user_id');

    final id = int.tryParse(userId ?? "");

    return id != null;
  }

  Future<bool> validateLogin() async {
    final isLogin = _authCubit.state.id;

    return isLogin != 0;
  }
}

import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/config/plugins/shared_preferences_plugin.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/entities.dart';

class InitAppController extends ControllerEntity {
  InitAppController(
    super.overlayShow,
    super.overlayHide,
    super.mounted,
  );

  final AuthCubit _authCubit = getIt<AuthCubit>();
  final ThemeCubit _themeCubit = getIt<ThemeCubit>();

  Future<ResponseControllerEntity?> getAllData() async {
    final avatar = await SharedPreferencesPlugin.getString(key: 'avatar');

    _authCubit.setState(img: avatar);

    await _themeCubit.initTheme();

    if (!mounted) return null;

    return null;
  }
}

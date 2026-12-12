import 'package:accounting_app/config/get_it/service_locator.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/config/helpers/formatter_types.dart';
import 'package:accounting_app/modules/shared/domain/entities/controller_entity.dart';

class FormInformationController extends ControllerEntity {
  final void Function(void Function() fn) setState;

  FormInformationController(
    super.overlayShow,
    super.overlayHide,
    super.mounted, {
    required this.setState,
  });

  final AuthCubit _authCubit = getIt<AuthCubit>();

  Map<String, String> _form = {
    'username': '',
    'number-fornight': '1',
    'profit-first-fornight': '',
    'profit-last-fornight': '',
  };

  void setForm(String key, String? value) {
    setState(() {
      _form[key] = value ?? "";
    });
  }

  Future<void> saveInformation() async {
    overlayShow();

    _authCubit.setState(
      username: _form['username'],
      numberFortnight: int.tryParse(_form['number-fornight'] ?? ''),
      profitFirstFortnight:
          FormatterTypes.currencyToInteger(_form['profit-first-fornight']),
      profitLastFortnight:
          FormatterTypes.currencyToInteger(_form['profit-last-fornight']),
    );

    if (!mounted) return;

    overlayHide();
  }

  void dispose() {
    _form = {
      'username': '',
      'number-fornight': '1',
      'profit-first-fornight': '',
      'profit-last-fornight': '',
    };
  }

  String get username => _form['username']!;
  String get numberFornight => _form['number-fornight']!;
  String get profitFirstFornight => _form['profit-first-fornight']!;
  String get profitLastFornight => _form['profit-last-fornight']!;
}

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/presentation/controllers/widgets/form_login_controller.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/button_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/input_widget.dart';

final formLoginKeyAuth = GlobalKey<FormState>();

const _keyPassword = ValueKey('password');

class FormLoginWidget extends StatelessWidget {
  const FormLoginWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    final controller = FormLoginController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      context.mounted,
    );

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Form(
          key: formLoginKeyAuth,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InputWidget(
                key: _keyPassword,
                initialValue: controller.formPassword,
                label: "Contraseña",
                prefixIcon: Icons.lock,
                hintText: "Ej: n36N[3`)834?",
                formatters: [
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) => {
                  controller.setPassword(value),
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }

                  return null;
                },
                inputType: InputType.password,
              ),
              const SizedBox(height: 10),
              Text.rich(
                TextSpan(
                  text: '¿Olvidaste la contraseña? ',
                  style: const TextStyle(fontSize: 14),
                  children: [
                    TextSpan(
                      text: 'pulsa click aquí',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: themeCubit.primaryColor,
                      ),
                    ),
                  ],
                ),
              )
            ],
          ),
        ),
        const SizedBox(height: 25),
        ButtonWidget(
          label: 'Ingresar',
          function: () {
            final form = formLoginKeyAuth.currentState;

            _onSubmit(context, form, controller.login);
          },
        ),
      ],
    );
  }
}

void _onSubmit(
  BuildContext context,
  FormState? form,
  Future<ResponseControllerEntity?> Function() function,
) async {
  if (form == null || !form.validate()) return;

  final response = await function();

  if (!context.mounted) return;

  if (response != null) {
    Modals.modalAlert(context: context, message: response.message);

    return;
  }

  NavigationShellProvider.of(context)?.navigationShell.goBranch(0);
}

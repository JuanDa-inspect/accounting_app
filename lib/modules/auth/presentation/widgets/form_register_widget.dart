import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:accounting_app/config/helpers/helpers.dart';
import 'package:accounting_app/modules/auth/presentation/controllers/widgets/form_register_controller.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/button_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/input_widget.dart';

final formRegisterKeyAuth = GlobalKey<FormState>();

const _keyPassword = ValueKey('password');
const _keyRetryPassword = ValueKey('retry-passowrd');
const _keyKeyWord = ValueKey('key-word');

class FormRegisterWidget extends StatefulWidget {
  const FormRegisterWidget({
    super.key,
  });

  @override
  State<FormRegisterWidget> createState() => _FormRegisterWidgetState();
}

class _FormRegisterWidgetState extends State<FormRegisterWidget> {
  late FormRegisterController _controller;

  @override
  void initState() {
    super.initState();

    _controller = FormRegisterController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
      setState: setState,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Form(
          key: formRegisterKeyAuth,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              InputWidget(
                key: _keyPassword,
                initialValue: _controller.password,
                label: "Contraseña",
                prefixIcon: Icons.lock,
                hintText: "Ej: n36N[3`)834?",
                formatters: [
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) => {
                  _controller.setForm('password', value),
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "La contraseña es requerido";
                  }

                  if (value.length < 7) {
                    return "El campo debe tener mas de 8 caracteres";
                  }

                  return null;
                },
                inputType: InputType.password,
              ),
              const SizedBox(height: 15),
              InputWidget(
                key: _keyRetryPassword,
                initialValue: _controller.retryPassword,
                label: "Confirmar contraseña",
                prefixIcon: Icons.lock,
                hintText: "Ej: n36N[3`)834?",
                formatters: [
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) => {
                  _controller.setForm("retry-password", value),
                },
                validator: (value) {
                  if (value != _controller.password) {
                    return "La contraseña no coincide con la ingresada";
                  }

                  return null;
                },
                inputType: InputType.password,
              ),
              const SizedBox(height: 15),
              InputWidget(
                key: _keyKeyWord,
                initialValue: _controller.keyWord,
                label: "Palabra clave",
                prefixIcon: Icons.key,
                hintText: "Ej: galaxia",
                formatters: [
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) => {
                  _controller.setForm('key-word', value),
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El campo es requerido";
                  }

                  if (value.length < 5) {
                    return "El campo debe tener mas de 5 caracteres";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 10),
              const Text(
                'Te servira si llegas a olvidar la contraseña',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ButtonWidget(
          label: 'Registrar',
          function: () {
            final form = formRegisterKeyAuth.currentState;

            _onSubmit(context, form, _controller.register);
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

  context.push('/auth-login');
}

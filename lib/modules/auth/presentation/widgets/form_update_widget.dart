import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/presentation/controllers/widgets/form_update_controller.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/button_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/input_widget.dart';

final formUpdateKeyAuth = GlobalKey<FormState>();

const _keyUsername = ValueKey('username');
const _keyEmail = ValueKey('email');

class FormUpdateWidget extends StatefulWidget {
  const FormUpdateWidget({
    super.key,
  });

  @override
  State<FormUpdateWidget> createState() => _FormUpdateWidgetState();
}

class _FormUpdateWidgetState extends State<FormUpdateWidget> {
  late FormUpdateController _controller;

  @override
  void initState() {
    super.initState();

    _controller = FormUpdateController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
      setState: setState,
    );

    _controller.initState();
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
          key: formUpdateKeyAuth,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              InputWidget(
                key: _keyUsername,
                initialValue: _controller.username,
                label: "Nombre de usuario",
                prefixIcon: Icons.person,
                hintText: "Ej: Juan, María, Mohamed",
                formatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚüÜñÑ\s]'),
                  ),
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) {
                  _controller.setForm('username', value);
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El concepto es requerido";
                  }

                  if (value.length < 2) {
                    return "El campo debe tener mas de 1 caracter";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              InputWidget(
                key: _keyEmail,
                initialValue: _controller.email,
                label: "Correo electrónico (opcional)",
                prefixIcon: Icons.email,
                hintText: "Ej: juan@example.com",
                formatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'[a-zA-Z0-9@._-]'),
                  ),
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) {
                  _controller.setForm('email', value);
                },
                validator: (value) {
                  return null;
                },
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ButtonWidget(
          label: 'Guardar',
          icon: const Icon(Icons.save),
          function: () {
            final form = formUpdateKeyAuth.currentState;

            _onSubmit(context, form, _controller.update);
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

  Modals.modalAlert(
    context: context,
    title: response!.status ? 'Exito' : 'Error',
    message: response.message,
  );

  return;
}

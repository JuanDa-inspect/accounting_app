import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:accounting_app/modules/auth/presentation/controllers/widgets/form_information_controller.dart';
import 'package:accounting_app/modules/shared/config/helpers/money_input_formatter_helper.dart';
import 'package:accounting_app/modules/shared/domain/entities/options.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/button_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/checkbox_input.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/input_widget.dart';

final formInformationKeyAuth = GlobalKey<FormState>();

const _keyUsername = ValueKey('username');
const _keyNumberFornight = ValueKey('number-fornight');
const _keyProfitFirstFornight = ValueKey('profit-first-fornight');
const _keyProfitLastFornight = ValueKey('profit-last-fornight');

class FormInformationWidget extends StatefulWidget {
  const FormInformationWidget({
    super.key,
  });

  @override
  State<FormInformationWidget> createState() => _FormInformationWidgetState();
}

class _FormInformationWidgetState extends State<FormInformationWidget> {
  late FormInformationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = FormInformationController(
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
          key: formInformationKeyAuth,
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
                onChanged: (String? value) => {
                  _controller.setForm('username', value),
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
              CheckboxInput(
                key: _keyNumberFornight,
                initialValue: _controller.numberFornight,
                label: 'Modalidad de pago',
                options: const [
                  Options(label: "Mensual", value: "1", icon: Icons.today),
                  Options(label: "Quincenal", value: "2", icon: Icons.event),
                ],
                onChanged: (String? value) => {
                  _controller.setForm('number-fornight', value),
                },
              ),
              const SizedBox(height: 15),
              InputWidget(
                key: _keyProfitFirstFornight,
                initialValue: _controller.profitFirstFornight,
                label: _controller.numberFornight == '1'
                    ? "Monto recibido"
                    : "Monto recibido en primer quincena",
                prefixIcon: Icons.attach_money_outlined,
                hintText: "Ej: 1.000.000",
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  MoneyInputFormatter(),
                  LengthLimitingTextInputFormatter(10),
                ],
                type: TextInputType.number,
                onChanged: (String? value) => {
                  _controller.setForm('profit-first-fornight', value),
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El monto es requerido";
                  }

                  if (int.parse(value.replaceAll('.', '')) < 0) {
                    return "El monto debe ser mayor a 0";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 15),
              AnimatedSize(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeInOut,
                alignment: Alignment.topCenter,
                child: _controller.numberFornight == '2'
                    ? InputWidget(
                        key: _keyProfitLastFornight,
                        initialValue: _controller.profitLastFornight,
                        label: "Monto recibido en segunda quincena",
                        prefixIcon: Icons.attach_money_outlined,
                        hintText: "1.000.000",
                        formatters: [
                          FilteringTextInputFormatter.digitsOnly,
                          MoneyInputFormatter(),
                          LengthLimitingTextInputFormatter(10),
                        ],
                        type: TextInputType.number,
                        onChanged: (String? value) =>
                            _controller.setForm('profit-last-fornight', value),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return "El monto es requerido";
                          }

                          if (int.parse(value.replaceAll('.', '')) < 0) {
                            return "El monto debe ser mayor a 0";
                          }

                          return null;
                        },
                      )
                    : const SizedBox(width: double.infinity),
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ButtonWidget(
          label: 'Continuar',
          function: () {
            final form = formInformationKeyAuth.currentState;

            _onSubmit(context, form, _controller.saveInformation);
          },
        ),
      ],
    );
  }
}

void _onSubmit(
  BuildContext context,
  FormState? form,
  Future<void> Function() function,
) async {
  if (form == null || !form.validate()) return;

  await function();

  if (!context.mounted) return;

  context.push('/auth/register');
}

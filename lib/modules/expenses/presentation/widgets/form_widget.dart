import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/form_expense/form_expense_cubit.dart';
import 'package:accounting_app/modules/shared/config/helpers/formatter_types.dart';
import 'package:accounting_app/modules/shared/config/helpers/money_input_formatter_helper.dart';
import 'package:accounting_app/modules/shared/domain/entities/options.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final formKeyExpense = GlobalKey<FormState>();

const _keyConcept = ValueKey('concept-expense');
const _keyAmount = ValueKey('amount-expense');

const _keyFortnight = ValueKey('fortnight-expense');
const _keyType = ValueKey('type-expense');

class FormWidget extends StatelessWidget {
  final String buttonTitle;
  final Future<ResponseControllerEntity?> Function() onSubmit;

  const FormWidget({
    super.key,
    required this.buttonTitle,
    required this.onSubmit,
  });

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final formExpenseCubit = context.watch<FormExpenseCubit>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Form(
          key: formKeyExpense,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              InputWidget(
                key: _keyConcept,
                initialValue: formExpenseCubit.state.concept,
                label: "Concepto",
                prefixIcon: Icons.article_outlined,
                hintText: "Ej: Arriendo, servicios, etc",
                formatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'[a-zA-ZáéíóúÁÉÍÓÚüÜñÑ\s]'),
                  ),
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) =>
                    formExpenseCubit.setForm(concept: value),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El concepto es requerido";
                  }

                  if (value.length < 2) {
                    return "El campo debe tener mas de 1 caracteres";
                  }
                  return null;
                },
              ),
              const SizedBox(height: 15),
              InputWidget(
                key: _keyAmount,
                initialValue: formExpenseCubit.state.amount,
                label: "Monto",
                prefixIcon: Icons.attach_money_outlined,
                hintText: "\$ 0",
                formatters: [
                  FilteringTextInputFormatter.digitsOnly,
                  MoneyInputFormatter(),
                  LengthLimitingTextInputFormatter(10),
                ],
                type: TextInputType.number,
                onChanged: (String? value) {
                  formExpenseCubit.setForm(
                    amount: FormatterTypes.currencyToInteger(value).toString(),
                  );
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El Monto es requerido";
                  }

                  return null;
                },
              ),
              const SizedBox(height: 15),
              Visibility(
                visible: authCubit.state.numberFortnight == 2,
                child: CheckboxInput(
                  key: _keyFortnight,
                  initialValue: formExpenseCubit.state.numberFortnight,
                  label: 'Quincena',
                  options: const [
                    Options(label: "Primera", value: "1", icon: Icons.today),
                    Options(label: "Ultima", value: "2", icon: Icons.event),
                  ],
                  onChanged: (String? value) =>
                      formExpenseCubit.setForm(numberFortnight: value),
                ),
              ),
              CheckboxInput(
                key: _keyType,
                initialValue: formExpenseCubit.state.isFixed,
                label: 'Tipo de egreso',
                options: const [
                  Options(label: "Fijo", value: "true", icon: Icons.push_pin),
                  Options(
                    label: "Variable",
                    value: "false",
                    icon: Icons.swap_vert,
                  )
                ],
                onChanged: (String? value) =>
                    formExpenseCubit.setForm(isFixed: value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ButtonWidget(
          label: buttonTitle,
          function: () {
            final form = formKeyExpense.currentState;

            _onSubmit(context, form, onSubmit);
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

  context.pop();
}

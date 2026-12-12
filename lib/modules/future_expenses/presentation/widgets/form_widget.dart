import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/form_future_expense/form_future_expense_cubit.dart';
import 'package:accounting_app/modules/shared/config/helpers/formatter_types.dart';
import 'package:accounting_app/modules/shared/config/helpers/money_input_formatter_helper.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final formKeyFutureExpense = GlobalKey<FormState>();

const _keyConcept = ValueKey('concept-transfer');
const _keyAmount = ValueKey('amount-transfer');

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
    final formFutureExpenseCubit = context.watch<FormFutureExpenseCubit>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Form(
          key: formKeyFutureExpense,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              InputWidget(
                key: _keyConcept,
                initialValue: formFutureExpenseCubit.state.concept,
                label: "Concepto",
                prefixIcon: Icons.article_outlined,
                hintText: "Ej: Productos, salidas, etc",
                formatters: [
                  FilteringTextInputFormatter.allow(
                    RegExp(r'^[a-zA-ZáéíóúÁÉÍÓÚüÜñÑ\s]+$'),
                  ),
                  LengthLimitingTextInputFormatter(55),
                ],
                type: TextInputType.text,
                onChanged: (String? value) =>
                    formFutureExpenseCubit.setForm(concept: value),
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
                initialValue: formFutureExpenseCubit.state.amount,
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
                  formFutureExpenseCubit.setForm(
                    amount: FormatterTypes.currencyToInteger(value).toString(),
                  );
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return "El Monto es requerido";
                  }

                  if (int.parse(value) < 50) {
                    return "El Monto debe ser un superior a \$50";
                  }

                  return null;
                },
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ButtonWidget(
          label: buttonTitle,
          function: () {
            final form = formKeyFutureExpense.currentState;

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

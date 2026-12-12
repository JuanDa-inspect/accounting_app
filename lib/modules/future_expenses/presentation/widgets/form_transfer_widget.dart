import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/auth.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/form_future_expense/form_future_expense_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/options.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/button_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/checkbox_input.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final formKeyTransfer = GlobalKey<FormState>();

const _keyFortnight = ValueKey('fortnight-transfer');
const _keyType = ValueKey('type-transfer');

class FormTransferWidget extends StatelessWidget {
  final Future<ResponseControllerEntity?> Function() onSubmit;

  const FormTransferWidget({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();
    final formFutureExpenses = context.watch<FormFutureExpenseCubit>();

    return Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Form(
          key: formKeyTransfer,
          autovalidateMode: AutovalidateMode.disabled,
          child: Column(
            children: [
              Visibility(
                visible: authCubit.state.numberFortnight == 2,
                child: CheckboxInput(
                  key: _keyFortnight,
                  initialValue: "1",
                  label: 'Quincena',
                  options: const [
                    Options(label: "Primera", value: "1", icon: Icons.today),
                    Options(label: "Ultima", value: "2", icon: Icons.event),
                  ],
                  onChanged: (String? value) =>
                      formFutureExpenses.setForm(numberFortnight: value),
                ),
              ),
              CheckboxInput(
                key: _keyType,
                initialValue: "true",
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
                    formFutureExpenses.setForm(isFixed: value),
              ),
            ],
          ),
        ),
        const SizedBox(height: 50),
        ButtonWidget(
          label: 'Transferir',
          function: () {
            final form = formKeyTransfer.currentState;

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

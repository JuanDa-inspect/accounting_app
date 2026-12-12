import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/shared/config/config.dart';
import 'package:accounting_app/modules/shared/domain/entities/response.dart';

import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/button_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/input_widget.dart';

final formUpdateProfitKey = GlobalKey<FormState>();

class UpdateProfitBottomSheetWidget extends StatefulWidget {
  final int numberFortnight;

  const UpdateProfitBottomSheetWidget({
    super.key,
    required this.numberFortnight,
  });

  @override
  State<UpdateProfitBottomSheetWidget> createState() =>
      _UpdateProfitBottomSheetWidgetState();
}

class _UpdateProfitBottomSheetWidgetState
    extends State<UpdateProfitBottomSheetWidget> {
  String amount = "";

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();

    return SingleChildScrollView(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text(
            "Actualizar ingresos",
            style: TextStyle(fontSize: 22),
          ),
          const SizedBox(height: 20),
          Form(
            key: formUpdateProfitKey,
            child: Column(
              children: [
                InputWidget(
                  label: "Nuevo monto",
                  prefixIcon: Icons.attach_money_outlined,
                  hintText: "1.000.000",
                  formatters: [
                    FilteringTextInputFormatter.digitsOnly,
                    MoneyInputFormatter(),
                    LengthLimitingTextInputFormatter(10),
                  ],
                  type: TextInputType.number,
                  onChanged: (String? value) {
                    setState(() {
                      amount = value ?? "";
                    });
                  },
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return "El Monto es requerido";
                    }

                    return null;
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 30),
          ButtonWidget(
            icon: const Icon(Icons.save),
            function: () => _update(
              context,
              formUpdateProfitKey,
              () {
                authCubit.saveProfitFortnight(
                  widget.numberFortnight,
                  FormatterTypes.currencyToInteger(amount),
                );
              },
              authCubit.updateUser,
            ),
            label: 'Guardar',
          )
        ],
      ),
    );
  }
}

void _update(
  BuildContext context,
  GlobalKey<FormState> formKey,
  VoidCallback saveInformation,
  Future<Response> Function() function,
) async {
  final form = formKey.currentState;

  if (form == null || !form.validate()) return;

  context.loaderOverlay.show();

  saveInformation();

  final response = await function();

  if (!context.mounted) return;

  context.loaderOverlay.hide();

  if (response.status) {
    context.pop();

    return;
  }

  Modals.modalAlert(context: context, message: response.message);
}

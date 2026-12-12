import 'package:accounting_app/config/helpers/helpers.dart';
import 'package:accounting_app/modules/expenses/presentation/controllers/screens/update_expenses_controller.dart';
import 'package:accounting_app/modules/expenses/presentation/widgets/form_widget.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UpdateExpensesScreen extends StatefulWidget {
  static const String name = 'update-expenses-screen';

  final String id;

  const UpdateExpensesScreen({
    super.key,
    required this.id,
  });

  @override
  State<UpdateExpensesScreen> createState() => _UpdateExpensesScreenState();
}

class _UpdateExpensesScreenState extends State<UpdateExpensesScreen> {
  late UpdateExpensesController _controller;

  @override
  void initState() {
    super.initState();

    _controller = UpdateExpensesController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
    );

    _getData(context, _controller.loadExpense, widget.id);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: "Actualizar egreso",
      subtitle: "Registra nuevos datos para el gasto",
      icon: Icons.edit_document,
      child: FormWidget(
        buttonTitle: "Actualizar",
        onSubmit: _controller.updateExpense,
      ),
    );
  }
}

void _getData(
  BuildContext context,
  Future<ResponseControllerEntity?> Function(String id) function,
  String id,
) async {
  final response = await function(id);

  if (!context.mounted) return;

  if (response != null) {
    Modals.modalAlert(context: context, message: response.message);
  }
}

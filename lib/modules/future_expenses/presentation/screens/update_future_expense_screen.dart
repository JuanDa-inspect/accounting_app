import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/future_expenses/presentation/controllers/screens/update_future_expense_controller.dart';
import 'package:accounting_app/modules/future_expenses/presentation/widgets/form_widget.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UpdateFutureExpenseScreen extends StatefulWidget {
  static const String name = 'update-future-expense-screen';

  final String id;

  const UpdateFutureExpenseScreen({super.key, required this.id});

  @override
  State<UpdateFutureExpenseScreen> createState() =>
      _UpdateFutureExpenseScreenState();
}

class _UpdateFutureExpenseScreenState extends State<UpdateFutureExpenseScreen> {
  late UpdateFutureExpenseController _controller;

  @override
  void initState() {
    super.initState();
    _controller = UpdateFutureExpenseController(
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
      title: "Actualizar gasto a futuro",
      subtitle: "Actualiza nuevos datos para el futuro gasto",
      icon: Icons.post_add_sharp,
      child: FormWidget(
        buttonTitle: 'Actualizar',
        onSubmit: _controller.updateExpense,
      ),
    );
  }
}

Future<void> _getData(
  BuildContext context,
  Future<ResponseControllerEntity?> Function(String) function,
  String id,
) async {
  final response = await function(id);

  if (!context.mounted) return;

  if (response != null) {
    Modals.modalAlert(context: context, message: response.message);
  }
}

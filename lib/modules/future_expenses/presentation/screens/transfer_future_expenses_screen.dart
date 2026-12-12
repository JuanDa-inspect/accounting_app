import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/future_expenses/presentation/controllers/screens/transfer_future_expense_controller.dart';
import 'package:accounting_app/modules/future_expenses/presentation/widgets/form_transfer_widget.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class TransferFutureExpensesScreen extends StatefulWidget {
  static const name = 'transfer-future-expenses-screen';

  final String id;

  const TransferFutureExpensesScreen({super.key, required this.id});

  @override
  State<TransferFutureExpensesScreen> createState() =>
      _TransferFutureExpensesScreenState();
}

class _TransferFutureExpensesScreenState
    extends State<TransferFutureExpensesScreen> {
  late TransferFutureExpenseController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TransferFutureExpenseController(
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
      title: "Transferir futuro gasto",
      subtitle: "Transfiere tus gastos a futuro a otro periodo",
      icon: Icons.arrow_forward_sharp,
      child: FormTransferWidget(
        onSubmit: _controller.transferFutureExpense,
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

import 'package:accounting_app/modules/future_expenses/presentation/controllers/screens/create_future_expense_controller.dart';
import 'package:accounting_app/modules/future_expenses/presentation/widgets/form_widget.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class CreateFutureExpenseScreen extends StatefulWidget {
  static const String name = 'create-future-expense-screen';

  const CreateFutureExpenseScreen({super.key});

  @override
  State<CreateFutureExpenseScreen> createState() =>
      _CreateFutureExpenseScreenState();
}

class _CreateFutureExpenseScreenState extends State<CreateFutureExpenseScreen> {
  late CreateFutureExpenseController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CreateFutureExpenseController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
    );

    _controller.clearData();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: "Nuevo gasto a futuro",
      subtitle: "Registra un gasto que se realizará en el futuro",
      icon: Icons.post_add_sharp,
      child: FormWidget(
        buttonTitle: 'Registrar',
        onSubmit: _controller.createFutureExpense,
      ),
    );
  }
}

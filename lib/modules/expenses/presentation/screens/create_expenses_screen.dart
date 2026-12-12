import 'package:accounting_app/modules/expenses/presentation/controllers/screens/create_expenses_controller.dart';
import 'package:accounting_app/modules/expenses/presentation/widgets/form_widget.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class CreateExpensesScreen extends StatefulWidget {
  static const String name = 'create-expenses-screen';

  const CreateExpensesScreen({super.key});

  @override
  State<CreateExpensesScreen> createState() => _CreateExpensesScreenState();
}

class _CreateExpensesScreenState extends State<CreateExpensesScreen> {
  late CreateExpensesController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CreateExpensesController(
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
      title: 'Nuevo egreso',
      subtitle: 'Registra un gasto',
      icon: Icons.post_add_sharp,
      child: FormWidget(
        buttonTitle: 'Registrar',
        onSubmit: _controller.createExpense,
      ),
    );
  }
}

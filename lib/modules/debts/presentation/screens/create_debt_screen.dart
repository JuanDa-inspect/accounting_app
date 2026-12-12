import 'package:accounting_app/modules/debts/presentation/controllers/screens/create_debt_controller.dart';
import 'package:accounting_app/modules/debts/presentation/widgets/form_widget.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class CreateDebtScreen extends StatefulWidget {
  static const name = 'create-debt-screen';

  const CreateDebtScreen({super.key});

  @override
  State<CreateDebtScreen> createState() => _CreateDebtScreenState();
}

class _CreateDebtScreenState extends State<CreateDebtScreen> {
  late CreateDebtController _controller;

  @override
  void initState() {
    super.initState();
    _controller = CreateDebtController(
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
      title: 'Nueva deuda',
      subtitle: 'Registra una deuda',
      icon: Icons.post_add_sharp,
      child: FormWidget(
        buttonTitle: 'Registrar',
        onSubmit: _controller.createDebt,
      ),
    );
  }
}

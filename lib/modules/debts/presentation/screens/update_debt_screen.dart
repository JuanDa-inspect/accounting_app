import 'package:accounting_app/config/helpers/helpers.dart';
import 'package:accounting_app/modules/debts/presentation/controllers/screens/update_debt_controller.dart';
import 'package:accounting_app/modules/debts/presentation/widgets/form_widget.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/form_screen_layout.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class UpdateDebtScreen extends StatefulWidget {
  static const String name = 'update-debt-screen';

  final String id;

  const UpdateDebtScreen({
    super.key,
    required this.id,
  });

  @override
  State<UpdateDebtScreen> createState() => _UpdateDebtScreenState();
}

class _UpdateDebtScreenState extends State<UpdateDebtScreen> {
  late UpdateDebtController _controller;

  @override
  void initState() {
    super.initState();

    _controller = UpdateDebtController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
    );

    _getData(context, _controller.loadDebt, widget.id);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FormScreenLayout(
      title: "Actualizar Deuda",
      subtitle: "Registra nuevos datos sobre la deuda",
      icon: Icons.edit_document,
      child: FormWidget(
        buttonTitle: "Actualizar",
        onSubmit: _controller.updateDebt,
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

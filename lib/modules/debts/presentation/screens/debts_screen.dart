import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/debts/presentation/controllers/screens/debts_controller.dart';
import 'package:accounting_app/modules/debts/presentation/widgets/widgets.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/tabs_widget.dart';
import 'package:flutter/material.dart';
import 'package:loader_overlay/loader_overlay.dart';

class DebtsScreen extends StatefulWidget {
  static const name = 'debts-screen';

  const DebtsScreen({super.key});

  @override
  State<DebtsScreen> createState() => _DebtsScreenState();
}

class _DebtsScreenState extends State<DebtsScreen> {
  late DebtsController _controller;

  @override
  void initState() {
    super.initState();

    _controller = DebtsController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
    );

    _getData(
      context,
      _controller.getData,
    );
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return TabsWidget(
      tabs: [
        (
          label: 'Mis deudas',
          icon: const Icon(Icons.trending_down),
          screen: MyDebtsWidget(
            function: _controller.deleteDebt,
          ),
        ),
        (
          label: 'Deudas contigo',
          icon: const Icon(Icons.trending_up),
          screen: OutstandingDebtsWidget(
            function: _controller.deleteDebt,
          ),
        ),
      ],
    );
  }
}

void _getData(
  BuildContext context,
  Future<ResponseControllerEntity?> Function() function,
) async {
  final response = await function();

  if (!context.mounted) return;

  if (response != null) {
    Modals.modalAlert(context: context, message: response.message);
  }
}

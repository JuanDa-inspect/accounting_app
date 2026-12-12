import 'package:accounting_app/modules/shared/presentation/widgets/floating_action_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class FloatingActionButtonExpenseWidget extends StatelessWidget {
  final String route;
  final IconData icon;

  const FloatingActionButtonExpenseWidget({
    super.key,
    required this.route,
    this.icon = Icons.add,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButtonWidget(
      onPressed: () {
        context.push(route);
      },
      icon: icon,
    );
  }
}

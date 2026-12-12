import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/expenses/presentation/controllers/widgets/card_expenses_fixed_controller.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/expenses/expenses_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/list_tile_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/popup_menu_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:accounting_app/config/helpers/human_formats.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class CardExpensesFixedWidget extends StatelessWidget {
  final int numberFortnight;
  final bool isFixed;

  const CardExpensesFixedWidget({
    super.key,
    required this.numberFortnight,
    required this.isFixed,
  });

  @override
  Widget build(BuildContext context) {
    final controller = CardExpensesFixedController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      context.mounted,
    );

    final expensesCubit = context.watch<ExpensesCubit>();

    return Visibility(
      visible: expensesCubit
          .filterExpenses(isFixed: isFixed, numberFortnight: numberFortnight)
          .isNotEmpty,
      child: Container(
        margin: const EdgeInsets.only(left: 15, right: 15, bottom: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              isFixed ? "Gastos fijos" : "Gastos variables",
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            ...expensesCubit
                .filterExpenses(
                    isFixed: isFixed, numberFortnight: numberFortnight)
                .map((expense) {
              return ListTileWidget(
                title: expense.concept,
                subtitle: HumanFormats.money(expense.amount.toString()),
                iconLeading: Icons.trending_down,
                trailing: PopupMenuButtonWidget(
                  items: [
                    (
                      label: 'Transferir',
                      icon: Icons.arrow_forward_sharp,
                      onTap: () {
                        _transfer(
                          context,
                          controller.transferExpense,
                          expense.id.toString(),
                        );
                      }
                    ),
                    (
                      label: 'Editar',
                      icon: Icons.edit,
                      onTap: () {
                        context.push('/expense/update/${expense.id}');
                      }
                    ),
                    (
                      label: 'Eliminar',
                      icon: Icons.delete,
                      onTap: () {
                        Modals.modalConfirm(
                          context: context,
                          title: '¿Deseas eliminar este gasto?',
                          function: () {
                            _delete(
                              context,
                              controller.deleteExpense,
                              expense.id.toString(),
                            );
                          },
                        );
                      }
                    ),
                  ],
                ),
              );
            }),
          ],
        ),
      ),
    );
  }
}

void _transfer(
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

void _delete(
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

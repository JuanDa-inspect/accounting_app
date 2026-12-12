import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/config/helpers/human_formats.dart';
import 'package:accounting_app/modules/future_expenses/presentation/controllers/screens/future_expenses_controller.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/future_expenses/future_expenses_cubit.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/list_tile_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/popup_menu_button_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:loader_overlay/loader_overlay.dart';

class FutureExpensesScreen extends StatefulWidget {
  static const name = 'future-expenses-screen';

  const FutureExpensesScreen({super.key});

  @override
  State<FutureExpensesScreen> createState() => _FutureExpensesScreenState();
}

class _FutureExpensesScreenState extends State<FutureExpensesScreen> {
  late FutureExpensesController _controller;

  @override
  void initState() {
    super.initState();

    _controller = FutureExpensesController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      mounted,
    );

    _getData(context, _controller.getAllData);
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    final futureExpensesCubit = context.watch<FutureExpensesCubit>();

    return Column(
      children: [
        Visibility(
          visible: futureExpensesCubit.state.futureExpenses.isEmpty,
          child: const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              'No hay ningún gasto futuro registrado',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            itemCount: futureExpensesCubit.state.futureExpenses.length,
            itemBuilder: (context, index) {
              final futureExpense =
                  futureExpensesCubit.state.futureExpenses[index];

              return ListTileWidget(
                title: futureExpense.concept,
                subtitle: HumanFormats.money(futureExpense.amount.toString()),
                iconLeading: Icons.trending_down,
                trailing: PopupMenuButtonWidget(
                  items: [
                    (
                      label: 'Transferir',
                      icon: Icons.arrow_forward_sharp,
                      onTap: () {
                        context.push(
                            '/future-expenses/transfer/${futureExpense.id}');
                      }
                    ),
                    (
                      label: 'Editar',
                      icon: Icons.edit,
                      onTap: () {
                        context.push(
                            '/future-expenses/update/${futureExpense.id}');
                      }
                    ),
                    (
                      label: 'Eliminar',
                      icon: Icons.delete,
                      onTap: () {
                        Modals.modalConfirm(
                          context: context,
                          title: '¿Eliminar gasto futuro?',
                          function: () => _controller.deleteFutureExpense(
                            futureExpense.id.toString(),
                          ),
                        );
                      }
                    ),
                  ],
                ),
              );
            },
          ),
        ),
        Card(
          elevation: 5.0,
          shape: const RoundedRectangleBorder(),
          margin: const EdgeInsets.all(0),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  "Total:",
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                Text(
                  HumanFormats.money(
                    futureExpensesCubit.totalAmountExpenses.toString(),
                  ),
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: themeCubit.primaryColor,
                  ),
                ),
              ],
            ),
          ),
        )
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

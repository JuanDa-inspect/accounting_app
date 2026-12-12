import 'package:accounting_app/config/helpers/human_formats.dart';
import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/list_tile_widget.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/debts/debts_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class MyDebtsWidget extends StatelessWidget {
  final Future<ResponseControllerEntity?> Function(String id) function;

  const MyDebtsWidget({super.key, required this.function});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    final debtsCubit = context.watch<DebtsCubit>();

    return Column(
      children: [
        Visibility(
          visible: debtsCubit.filterDebtIsMine.isEmpty,
          child: const Padding(
            padding: EdgeInsets.only(top: 10),
            child: Text(
              'No tienes deudas con nadie',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            itemCount: debtsCubit.filterDebtIsMine.length,
            itemBuilder: (context, index) {
              final debtsMine = debtsCubit.filterDebtIsMine[index];

              return ListTileWidget(
                  title: debtsMine.concept,
                  subtitle: HumanFormats.money(debtsMine.amount.toString()),
                  iconLeading: Icons.receipt_long,
                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                          onPressed: () {
                            context.push('/debt/update/${debtsMine.id}');
                          },
                          icon: Icon(
                            Icons.edit,
                            color: themeCubit.primaryColor,
                          )),
                      IconButton(
                          onPressed: () {
                            Modals.modalConfirm(
                              context: context,
                              title: '¿Deseas eliminar esta deuda?',
                              function: () {
                                _delete(
                                    context, function, debtsMine.id.toString());
                              },
                            );
                          },
                          icon: Icon(
                            Icons.delete,
                            color: themeCubit.primaryColor,
                          )),
                    ],
                  ));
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
                  HumanFormats.money(debtsCubit.state.totalDebt.toString()),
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

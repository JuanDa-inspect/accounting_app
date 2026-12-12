import 'package:accounting_app/config/config.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/expenses/expenses.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/list_tile_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CardProfitWidget extends StatelessWidget {
  final int numberFortnight;

  const CardProfitWidget({super.key, required this.numberFortnight});

  @override
  Widget build(BuildContext context) {
    final authState = context.watch<AuthCubit>().state;
    final themeCubit = context.watch<ThemeCubit>();

    return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: ListTileWidget(
          title: authState.numberFortnight == 1
              ? "Ingreso mensual"
              : "Ingreso quincenal",
          titleStyle: const TextStyle(fontSize: 18),
          iconLeading: Icons.account_balance,
          subtitle: themeCubit.state.showProfit
              ? HumanFormats.money(
                  numberFortnight == 1
                      ? authState.profitFirstFortnight.toString()
                      : authState.profitLastFortnight.toString(),
                )
              : "********",
          trailing: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              IconButton(
                  splashColor: Colors.transparent,
                  highlightColor: Colors.transparent,
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.all(0),
                  onPressed: () {
                    Modals.modalBottomSheet(
                      context: context,
                      isDismissible: true,
                      child: UpdateProfitBottomSheetWidget(
                          numberFortnight: numberFortnight),
                    );
                  },
                  icon: const Icon(Icons.edit)),
              themeCubit.state.showProfit
                  ? IconButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.all(0),
                      onPressed: themeCubit.toggleShowProfit,
                      icon: const Icon(Icons.visibility_off))
                  : IconButton(
                      splashColor: Colors.transparent,
                      highlightColor: Colors.transparent,
                      alignment: Alignment.centerRight,
                      padding: const EdgeInsets.all(0),
                      onPressed: themeCubit.toggleShowProfit,
                      icon: const Icon(Icons.visibility)),
            ],
          ),
        ));
  }
}

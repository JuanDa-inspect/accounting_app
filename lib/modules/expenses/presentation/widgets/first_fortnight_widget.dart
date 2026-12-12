import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/expenses/expenses_cubit.dart';
import 'widgets.dart';

class FirstFortnightWidget extends StatelessWidget {
  const FirstFortnightWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final expensesCubit = context.watch<ExpensesCubit>();
    final authState = context.watch<AuthCubit>().state;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CardProfitWidget(numberFortnight: 1),
          Align(
            alignment: Alignment.center,
            child: RadialAmountRemainingWidget(
              maxValue: authState.profitFirstFortnight.toDouble(),
              value: expensesCubit
                  .surplusFirstFortnight(authState.profitFirstFortnight)
                  .toDouble(),
            ),
          ),
          const CardExpensesFixedWidget(numberFortnight: 1, isFixed: true),
          const CardExpensesFixedWidget(numberFortnight: 1, isFixed: false),
        ],
      ),
    );
  }
}

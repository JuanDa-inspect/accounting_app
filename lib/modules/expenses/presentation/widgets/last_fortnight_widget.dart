import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/expenses/expenses_cubit.dart';
import 'widgets.dart';

class LastFortnightWidget extends StatelessWidget {
  const LastFortnightWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final expensesCubit = context.watch<ExpensesCubit>();
    final authState = context.watch<AuthCubit>().state;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CardProfitWidget(numberFortnight: 2),
          Align(
            alignment: Alignment.center,
            child: RadialAmountRemainingWidget(
              maxValue: authState.profitLastFortnight.toDouble(),
              value: expensesCubit
                  .surplusLastFortnight(authState.profitLastFortnight)
                  .toDouble(),
            ),
          ),
          const CardExpensesFixedWidget(numberFortnight: 2, isFixed: true),
          const CardExpensesFixedWidget(numberFortnight: 2, isFixed: false),
        ],
      ),
    );
  }
}

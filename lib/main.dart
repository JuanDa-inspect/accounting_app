import 'package:accounting_app/modules/auth/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/future_expenses/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/debts/presentation/cubits/cubits.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';

import 'config/config.dart';

class BloscsProvider extends StatelessWidget {
  const BloscsProvider({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<AuthCubit>(
          create: (_) => getIt<AuthCubit>(),
        ),
        BlocProvider<ExpensesCubit>(
          create: (_) => getIt<ExpensesCubit>(),
        ),
        BlocProvider<FormExpenseCubit>(
          create: (_) => getIt<FormExpenseCubit>(),
        ),
        BlocProvider<FutureExpensesCubit>(
          create: (_) => getIt<FutureExpensesCubit>(),
        ),
        BlocProvider<FormFutureExpenseCubit>(
          create: (_) => getIt<FormFutureExpenseCubit>(),
        ),
        BlocProvider<DebtsCubit>(
          create: (_) => getIt<DebtsCubit>(),
        ),
        BlocProvider<FormDebtCubit>(
          create: (_) => getIt<FormDebtCubit>(),
        ),
        BlocProvider<ThemeCubit>(
          create: (_) => getIt<ThemeCubit>(),
        ),
      ],
      child: const MainApp(),
    );
  }
}

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  serviceLocatorInit();

  runApp(const BloscsProvider());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return GlobalLoaderOverlay(
      overlayColor: Colors.black54,
      overlayWidgetBuilder: (_) {
        return Center(
          child: CircularProgressIndicator(
            color: themeCubit.primaryColor,
            backgroundColor: themeCubit.tertiaryColor,
          ),
        );
      },
      child: MaterialApp.router(
        routerConfig: appRouter,
        debugShowCheckedModeBanner: false,
        theme: themeCubit.getTheme(),
      ),
    );
  }
}

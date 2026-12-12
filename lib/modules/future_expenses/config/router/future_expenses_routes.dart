import 'package:accounting_app/modules/future_expenses/presentation/screens/screens.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final StatefulShellBranch futureExpensesRoutes = StatefulShellBranch(
  routes: [
    GoRoute(
      path: '/future-expenses',
      name: FutureExpensesScreen.name,
      builder: (BuildContext context, GoRouterState state) {
        return const FutureExpensesScreen();
      },
      routes: [
        ShellRoute(
          builder: (context, state, child) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: child,
            );
          },
          routes: [
            GoRoute(
              path: 'create',
              name: CreateFutureExpenseScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                return CreateFutureExpenseScreen(key: ValueKey(state.fullPath));
              },
            ),
            GoRoute(
              path: 'update/:id',
              name: UpdateFutureExpenseScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                final id = state.pathParameters['id'] ?? '0';

                return UpdateFutureExpenseScreen(
                  key: ValueKey(state.fullPath),
                  id: id,
                );
              },
            ),
            GoRoute(
              path: 'transfer/:id',
              name: TransferFutureExpensesScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                final id = state.pathParameters['id'] ?? '0';

                return TransferFutureExpensesScreen(
                  key: ValueKey(state.fullPath),
                  id: id,
                );
              },
            ),
          ],
        )
      ],
    ),
  ],
);

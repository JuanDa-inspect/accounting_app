import 'package:accounting_app/modules/expenses/presentation/screens/screens.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final StatefulShellBranch expensesRoutes = StatefulShellBranch(
  routes: [
    GoRoute(
      path: '/expense',
      name: FortnightScreen.name,
      builder: (BuildContext context, GoRouterState state) {
        return const FortnightScreen();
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
              name: CreateExpensesScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                return CreateExpensesScreen(key: ValueKey(state.fullPath));
              },
            ),
            GoRoute(
              path: 'update/:id',
              name: UpdateExpensesScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                final id = state.pathParameters['id'] ?? '0';

                return UpdateExpensesScreen(
                    key: ValueKey(state.fullPath), id: id);
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

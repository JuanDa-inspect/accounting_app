import 'package:accounting_app/modules/debts/presentation/screens/screens.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final StatefulShellBranch debtsRoutes = StatefulShellBranch(
  routes: [
    GoRoute(
      path: '/debt',
      name: DebtsScreen.name,
      builder: (BuildContext context, GoRouterState state) {
        return const DebtsScreen();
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
              name: CreateDebtScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                return CreateDebtScreen(key: ValueKey(state.fullPath));
              },
            ),
            GoRoute(
              path: 'update/:id',
              name: UpdateDebtScreen.name,
              builder: (BuildContext context, GoRouterState state) {
                final id = state.pathParameters['id'] ?? '0';

                return UpdateDebtScreen(key: ValueKey(state.fullPath), id: id);
              },
            ),
          ],
        ),
      ],
    ),
  ],
);

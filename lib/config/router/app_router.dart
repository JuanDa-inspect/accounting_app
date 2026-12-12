import 'package:accounting_app/modules/debts/config/router/debts_routes.dart';
import 'package:accounting_app/modules/expenses/config/routes/expenses_routes.dart';
import 'package:accounting_app/modules/future_expenses/config/router/future_expenses_routes.dart';
import 'package:accounting_app/modules/auth/config/router/auth_routes.dart';
import 'package:accounting_app/modules/shared/config/routes/shared_routes.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:accounting_app/modules/shared/presentation/screens/error_builder_screen.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

final GlobalKey<NavigatorState> _rootNavigatorKey = GlobalKey<NavigatorState>();

final GoRouter appRouter = GoRouter(
  navigatorKey: _rootNavigatorKey,
  debugLogDiagnostics: true, // ← Agrega esto
  initialLocation: '/',
  errorBuilder: (context, state) => const ErrorBuilderScreen(),
  routes: [
    StatefulShellRoute.indexedStack(
      builder: (
        BuildContext context,
        GoRouterState state,
        StatefulNavigationShell navigationShell,
      ) {
        return AppLayout(
          navigationShell: navigationShell,
        );
      },
      branches: [
        expensesRoutes,
        futureExpensesRoutes,
        debtsRoutes,
        authRoutes,
        sharedRoutes,
      ],
    ),
  ],
);

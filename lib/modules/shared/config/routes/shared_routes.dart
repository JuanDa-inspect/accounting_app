import 'package:accounting_app/modules/shared/presentation/screens/init_app_screen.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';

final StatefulShellBranch sharedRoutes = StatefulShellBranch(
  routes: [
    GoRoute(
      path: '/',
      name: InitAppScreen.name,
      builder: (BuildContext context, GoRouterState state) {
        return const InitAppScreen();
      },
    ),
  ],
);

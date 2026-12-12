import 'package:accounting_app/config/utils/widgets_for_route.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/drawer_widget.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppLayout extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const AppLayout({
    super.key,
    required this.navigationShell,
  });

  @override
  Widget build(BuildContext context) {
    String location = GoRouterState.of(context).uri.toString();

    final endsWithNumber = RegExp(r'/\d+$');

    if (endsWithNumber.hasMatch(location)) {
      location = location.replaceFirst(endsWithNumber, '');
    }

    return NavigationShellProvider(
      navigationShell: navigationShell,
      child: Scaffold(
        appBar: getAppBarForRoute(location),
        drawer: const DrawerWidget(),
        body: navigationShell,
        floatingActionButton: getFloatingActionButtonForRoute(location),
        floatingActionButtonLocation:
            getFloatingActionButtonLocationForRoute(location),
      ),
    );
  }
}

class NavigationShellProvider extends InheritedWidget {
  final StatefulNavigationShell navigationShell;

  const NavigationShellProvider({
    super.key,
    required this.navigationShell,
    required super.child,
  });

  @override
  bool updateShouldNotify(NavigationShellProvider oldWidget) {
    return navigationShell != oldWidget.navigationShell;
  }

  static NavigationShellProvider? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<NavigationShellProvider>();
  }
}

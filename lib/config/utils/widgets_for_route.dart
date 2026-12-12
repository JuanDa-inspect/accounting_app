import 'package:accounting_app/modules/auth/auth.dart';
import 'package:accounting_app/modules/expenses/presentation/widgets/floating_action_button_expense_widget.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

const Map<String, PreferredSizeWidget?> mapRoutesAppBar = {
  '/': AppBarInitAppWidget(),
  '/auth-login': null,
  '/auth/information': null,
  '/auth-profile': AppBarProfileWidget(),
  '/expense': AppBarHomeWidget(),
  '/future-expenses': AppBarHomeWidget(),
  '/debt': AppBarHomeWidget(),
};

const Map<String, Widget> mapRoutesFloatingActionButton = {
  '/expense': FloatingActionButtonExpenseWidget(route: '/expense/create'),
  '/future-expenses': FloatingActionButtonExpenseWidget(
    route: '/future-expenses/create',
  ),
  '/debt': FloatingActionButtonExpenseWidget(
    route: '/debt/create',
  ),
};

const Map<String, FloatingActionButtonLocation>
    mapRoutesFloatingActionButtonLocation = {
  '/expense': FloatingActionButtonLocation.centerFloat,
  '/future-expenses': FloatingActionButtonLocation.centerFloat,
  '/debt': FloatingActionButtonLocation.centerFloat,
};

PreferredSizeWidget? getAppBarForRoute(String route) {
  if (mapRoutesAppBar.containsKey(route)) {
    return mapRoutesAppBar[route]; // puede devolver null a propósito
  }

  return const AppBarBackWidget();
}

Widget? getFloatingActionButtonForRoute(String route) {
  return mapRoutesFloatingActionButton[route];
}

FloatingActionButtonLocation? getFloatingActionButtonLocationForRoute(
  String route,
) {
  return mapRoutesFloatingActionButtonLocation[route];
}

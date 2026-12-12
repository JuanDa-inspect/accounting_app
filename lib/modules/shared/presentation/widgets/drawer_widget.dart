import 'package:accounting_app/config/plugins/shared_preferences_plugin.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/avatar_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef TileType = ({
  IconData leading,
  String title,
  String subTitle,
});

final List<TileType> drawerTiles = [
  (
    leading: Icons.account_balance_outlined,
    title: 'Inicio',
    subTitle: 'Registra un nuevo gasto',
  ),
  (
    leading: Icons.assignment_add,
    title: 'Futuros gastos',
    subTitle: 'Apunta futuros gastos planeados',
  ),
  (
    leading: Icons.remove_circle_outline,
    title: 'Deudas',
    subTitle: 'Apunta deudas que tengas con alguien o alguien tenga contigo',
  ),
];

class DrawerWidget extends StatelessWidget {
  const DrawerWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final authCubit = context.watch<AuthCubit>();

    return Drawer(
      child: Padding(
        padding: const EdgeInsets.all(0),
        child: Column(
          children: [
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.35,
              child: DrawerHeader(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      authCubit.state.username,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                    ),
                    GestureDetector(
                      onTap: () {
                        SharedPreferencesPlugin.setInt(
                          key: 'index_branch',
                          value: NavigationShellProvider.of(context)
                                  ?.navigationShell
                                  .currentIndex ??
                              0,
                        );
                        Scaffold.of(context).closeDrawer();
                        NavigationShellProvider.of(context)
                            ?.navigationShell
                            .goBranch(3);
                      },
                      child: AvatarWidget(
                        imagePath: authCubit.state.img,
                        size: 150,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 15),
              alignment: Alignment.topCenter,
              child: const Text(
                '¿Qué deseas hacer?',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            ...drawerTiles.asMap().entries.map((entry) {
              final navigationShell = NavigationShellProvider.of(context);

              return ListTile(
                selected:
                    navigationShell?.navigationShell.currentIndex == entry.key,
                selectedColor: context.read<ThemeCubit>().primaryColor,
                leading: Icon(entry.value.leading),
                title: Text(
                  entry.value.title,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(entry.value.subTitle),
                onTap: () {
                  Scaffold.of(context).closeDrawer();
                  NavigationShellProvider.of(context)
                      ?.navigationShell
                      .goBranch(entry.key);
                },
              );
            }),
          ],
        ),
      ),
    );
  }
}

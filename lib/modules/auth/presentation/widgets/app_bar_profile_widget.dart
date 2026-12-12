import 'package:accounting_app/config/plugins/shared_preferences_plugin.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:flutter/material.dart';

class AppBarProfileWidget extends StatelessWidget
    implements PreferredSizeWidget {
  const AppBarProfileWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.home_filled),
        onPressed: () async {
          final lastIndexBranch =
              await SharedPreferencesPlugin.getInt(key: 'index_branch');

          if (!context.mounted) return;

          Scaffold.of(context).closeDrawer();
          NavigationShellProvider.of(context)
              ?.navigationShell
              .goBranch(lastIndexBranch);
        },
      ),
      centerTitle: true,
      title: const Text('Mi Perfil'),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

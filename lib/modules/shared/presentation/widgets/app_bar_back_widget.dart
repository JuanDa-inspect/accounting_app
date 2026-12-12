import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class AppBarBackWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarBackWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      leading: IconButton(
        icon: const Icon(Icons.arrow_back),
        onPressed: () {
          context.pop();
        },
      ),
      title: const Text(
        'Volver',
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

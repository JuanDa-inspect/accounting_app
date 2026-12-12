import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AppBarHomeWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarHomeWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();
    final authState = context.watch<AuthCubit>().state;

    return AppBar(
      leading: GestureDetector(
        onTap: () {
          Scaffold.of(context).openDrawer();
        },
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: AvatarWidget(
            imagePath: authState.img,
            size: 5,
          ),
        ),
      ),
      title: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Bienvenido",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          Text(
            "Hola ${authState.username}, ¿Comó estas?",
            style: const TextStyle(fontSize: 14),
          ),
        ],
      ),
      elevation: 4,
      actions: [
        IconButton(
          icon: const Icon(Icons.color_lens),
          onPressed: () async {
            Modals.modalBottomSheet(
              context: context,
              child: const BottomSheetSchemasModalWidget(),
            );
          },
        ),
        themeCubit.state.theme
            ? IconButton(
                icon: const Icon(Icons.nightlight_round),
                onPressed: () async =>
                    await context.read<ThemeCubit>().toggleTheme(theme: false),
              )
            : IconButton(
                icon: const Icon(Icons.wb_sunny),
                onPressed: () async =>
                    await context.read<ThemeCubit>().toggleTheme(theme: true),
              ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

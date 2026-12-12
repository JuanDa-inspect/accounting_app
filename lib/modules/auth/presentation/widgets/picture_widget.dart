import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loader_overlay/loader_overlay.dart';
import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/presentation/controllers/widgets/picture_controller.dart';
import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/avatar_widget.dart';

class PictureWidget extends StatelessWidget {
  const PictureWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = PictureController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      context.mounted,
    );

    final img = context.watch<AuthCubit>().state.img;

    return Center(
      child: Stack(
        children: [
          GestureDetector(
            onTap: () {
              _viewPicture(context, img);
            },
            child: AvatarWidget(
              imagePath: img,
              size: 220,
            ),
          ),
          Positioned(
            bottom: 10,
            right: 10,
            child: GestureDetector(
              onTap: () {
                controller.pickPhoto();
              },
              child: CircleAvatar(
                radius: 24,
                backgroundColor: context.read<ThemeCubit>().tertiaryColor,
                child: const Icon(Icons.edit, size: 25),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

void _viewPicture(BuildContext context, String img) {
  Modals.previewFile(context: context, url: img);
}

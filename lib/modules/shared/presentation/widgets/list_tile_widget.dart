import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ListTileWidget extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final String? subtitle;
  final TextStyle? subtitleStyle;
  final IconData iconLeading;
  final Widget? trailing;

  const ListTileWidget({
    super.key,
    required this.title,
    this.titleStyle,
    this.subtitle,
    this.subtitleStyle,
    required this.iconLeading,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 5),
      leading: CircleAvatar(
        backgroundColor: themeCubit.primaryColor.withOpacity(0.1),
        radius: 25,
        child: Icon(
          iconLeading,
          color: themeCubit.primaryColor,
        ),
      ),
      title: Text(
        title,
        style: titleStyle ??
            const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
      ),
      subtitle: Text(
        subtitle ?? '',
        style: subtitleStyle ??
            TextStyle(
              fontSize: 18,
              color: themeCubit.primaryColor,
            ),
      ),
      trailing: trailing,
    );
  }
}

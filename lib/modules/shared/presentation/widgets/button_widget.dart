import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ButtonWidget extends StatelessWidget {
  final String label;
  final Widget? icon;
  final IconAlignment alignmentIcon;
  final void Function()? function;

  final Size size;
  final EdgeInsets padding;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const ButtonWidget({
    super.key,
    required this.label,
    this.icon,
    this.alignmentIcon = IconAlignment.start,
    required this.function,
    this.size = const Size(double.maxFinite, 40),
    this.padding = const EdgeInsets.symmetric(horizontal: 20),
    this.backgroundColor,
    this.foregroundColor,
  });

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    return TextButton.icon(
      label: Text(
        label,
        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
      ),
      icon: icon,
      iconAlignment: alignmentIcon,
      onPressed: function,
      style: ButtonStyle(
        backgroundColor: WidgetStateProperty.all(themeCubit.tertiaryColor),
        foregroundColor: WidgetStateProperty.all(Colors.white),
        padding: WidgetStateProperty.all(padding),
        shape: WidgetStateProperty.all(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10), // Bordes redondeados
            side: const BorderSide(
              color: Colors.transparent,
              width: 2,
            ), // Borde de color
          ),
        ),
        fixedSize: WidgetStateProperty.all(size),
      ),
    );
  }
}

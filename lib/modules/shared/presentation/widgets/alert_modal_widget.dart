import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AlertModalWidget extends StatelessWidget {
  final String title;
  final List<Widget> content;
  final List<Widget>? actions;

  const AlertModalWidget({
    super.key,
    required this.title,
    this.content = const [],
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(
        side: BorderSide(
          color: context.read<ThemeCubit>().primaryColor,
          width: 0.2,
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      title: Text(
        title,
        style: const TextStyle(fontSize: 20),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [...content],
      ),
      actions: actions,
    );
  }
}

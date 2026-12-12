import 'package:accounting_app/modules/shared/presentation/cubits/theme_cubit/theme_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class BottomSheetSchemasModalWidget extends StatelessWidget {
  const BottomSheetSchemasModalWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final themeCubit = context.watch<ThemeCubit>();

    final colors = themeCubit.colors;

    return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "Cambiar tema",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            ListView.builder(
              shrinkWrap: true,
              itemCount: colors.length,
              itemBuilder: (BuildContext context, int index) {
                return ListTile(
                  onTap: () async {
                    await themeCubit.toggleSchema(schema: index);

                    if (!context.mounted) return;

                    context.pop();
                  },
                  title: Text("Tema ${colors[index]}",
                      style: TextStyle(color: colors[index])),
                );
              },
            ),
          ],
        ));
  }
}

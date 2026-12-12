import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:flutter/material.dart';

class ErrorBuilderScreen extends StatelessWidget {
  const ErrorBuilderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pagina no encontrada"),
      ),
      body: Center(
        child: TextButton(
          child: const Text("Volver al inicio"),
          onPressed: () {
            NavigationShellProvider.of(context)?.navigationShell.goBranch(1);
          },
        ),
      ),
    );
  }
}

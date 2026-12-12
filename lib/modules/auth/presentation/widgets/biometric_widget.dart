import 'package:accounting_app/config/helpers/modals.dart';
import 'package:accounting_app/modules/auth/presentation/controllers/widgets/biometric_controller.dart';
import 'package:accounting_app/modules/shared/domain/entities/response_controller_entity.dart';
import 'package:accounting_app/modules/shared/presentation/layouts/app_layout.dart';
import 'package:flutter/material.dart';
import 'package:accounting_app/config/plugins/biometric_plugin.dart';
import 'package:loader_overlay/loader_overlay.dart';

class BiometricWidget extends StatefulWidget {
  const BiometricWidget({super.key});

  @override
  State<BiometricWidget> createState() => _BiometricWidgetState();
}

class _BiometricWidgetState extends State<BiometricWidget> {
  late BiometricController _controller;

  @override
  void initState() {
    super.initState();

    _controller = BiometricController(
      () => context.loaderOverlay.show(),
      () => context.loaderOverlay.hide(),
      context.mounted,
      plugin: BiometricPlugin(),
      setState: setState,
    );

    _controller.init();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Visibility(
      visible: _controller.isAvailable,
      child: GestureDetector(
        onTap: () async {
          await _onSubmit(context, _controller.login);
        },
        child: const Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(Icons.fingerprint, size: 100),
            SizedBox(height: 10),
            Text(
              'Iniciar sesion con huella',
              style: TextStyle(fontSize: 18),
            )
          ],
        ),
      ),
    );
  }
}

Future<void> _onSubmit(
  BuildContext context,
  Future<ResponseControllerEntity?> Function() function,
) async {
  final response = await function();

  if (!context.mounted) return;

  if (response != null) {
    Modals.modalAlert(context: context, message: response.message);

    return;
  }

  NavigationShellProvider.of(context)?.navigationShell.goBranch(0);
}

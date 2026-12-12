import 'dart:io';

import 'package:accounting_app/modules/shared/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class Modals {
  static Future<void> modalAlert({
    required BuildContext context,
    String title = 'Error',
    required String message,
  }) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertModalWidget(
            title: title,
            content: [
              Text(
                message,
                style: const TextStyle(fontSize: 16),
              ),
            ],
            actions: [
              TextButton(
                onPressed: () {
                  context.pop();
                },
                child: const Text("Aceptar"),
              ),
            ],
          );
        });
  }

  static Future<void> modalConfirm({
    required BuildContext context,
    required String title,
    required VoidCallback function,
  }) {
    return showDialog(
        context: context,
        barrierDismissible: false,
        builder: (BuildContext context) {
          return AlertModalWidget(
            title: title,
            actions: [
              TextButton(
                onPressed: () {
                  context.pop();
                },
                child: const Text("Cancelar"),
              ),
              TextButton(
                onPressed: () {
                  function();
                  context.pop();
                },
                child: const Text("Aceptar"),
              ),
            ],
          );
        });
  }

  static Future<void> modalBottomSheet({
    required BuildContext context,
    bool isDismissible = false,
    required Widget child,
  }) {
    return showModalBottomSheet(
      context: context,
      useRootNavigator: true,
      isScrollControlled: true,
      useSafeArea: true,
      isDismissible: isDismissible,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (BuildContext context) {
        final bottomInset = MediaQuery.viewInsetsOf(context).bottom;

        return Padding(
          padding: EdgeInsets.only(bottom: bottomInset),
          child: Container(
            padding: const EdgeInsets.fromLTRB(15, 20, 15, 25),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
            ),
            width: double.infinity,
            child: child,
          ),
        );
      },
    );
  }

  static Future<void> previewFile({
    required BuildContext context,
    required String url,
  }) {
    return showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.85),
      barrierDismissible: true,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(16), // margen alrededor
          child: ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: url.isEmpty
                ? Image.asset(
                    'assets/shared/empty-photo.jpg',
                    fit: BoxFit.cover,
                  )
                : Image.file(
                    File(url),
                    fit: BoxFit.cover,
                  ),
          ),
        );
      },
    );
  }
}

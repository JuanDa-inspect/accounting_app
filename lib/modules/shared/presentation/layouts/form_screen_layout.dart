import 'package:accounting_app/modules/shared/presentation/widgets/list_tile_widget.dart';
import 'package:flutter/material.dart';

class FormScreenLayout extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Widget child;

  const FormScreenLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTileWidget(
          title: title,
          subtitle: subtitle,
          subtitleStyle: const TextStyle(
            fontSize: 14,
            color: Colors.grey,
          ),
          iconLeading: icon,
        ),
        const SizedBox(height: 10),
        child,
      ],
    );
  }
}

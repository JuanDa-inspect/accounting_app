import 'package:flutter/material.dart';

class FloatingActionButtonWidget extends StatelessWidget {
  final EdgeInsetsGeometry padding;
  final VoidCallback onPressed;
  final IconData icon;

  const FloatingActionButtonWidget({
    super.key,
    this.padding = const EdgeInsets.all(0),
    required this.onPressed,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: FloatingActionButton(
        onPressed: onPressed,
        child: Icon(
          icon,
          size: 30,
        ),
      ),
    );
  }
}

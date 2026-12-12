import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class AppBarAuthWidget extends StatelessWidget implements PreferredSizeWidget {
  const AppBarAuthWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AppBar(
      automaticallyImplyLeading: false,
      backgroundColor: Colors.transparent,
      elevation: 0,
      scrolledUnderElevation: 0,
      systemOverlayStyle: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark, // Android: íconos oscuros
        statusBarBrightness:
            Brightness.light, // iOS: fondo claro => íconos oscuros
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}

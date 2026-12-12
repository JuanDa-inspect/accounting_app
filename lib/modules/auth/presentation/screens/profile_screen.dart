import 'package:accounting_app/modules/auth/presentation/widgets/widgets.dart';
import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  static const name = 'auth-screen';

  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(15, 15, 15, 10),
      child: Column(
        children: [
          PictureWidget(),
          SizedBox(height: 25),
          FormUpdateWidget(),
        ],
      ),
    );
  }
}

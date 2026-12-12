import 'package:accounting_app/modules/auth/presentation/cubits/auth/auth_cubit.dart';
import 'package:accounting_app/modules/auth/presentation/widgets/biometric_widget.dart';
import 'package:accounting_app/modules/auth/presentation/widgets/form_login_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:accounting_app/modules/shared/presentation/widgets/avatar_widget.dart';

class LoginScreen extends StatelessWidget {
  static const String name = 'login-screen';

  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final img = context.watch<AuthCubit>().state.img;

    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(15, 40, 15, 0),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          children: [
            const Align(
              alignment: Alignment.topCenter,
              child: Text(
                "Bienvenido",
                style: TextStyle(fontSize: 40),
              ),
            ),
            const SizedBox(height: 30),
            Align(
              alignment: Alignment.topCenter,
              child: AvatarWidget(
                imagePath: img,
                size: 170,
              ),
            ),
            const SizedBox(height: 40),
            const FormLoginWidget(),
            const SizedBox(height: 40),
            const BiometricWidget()
          ],
        ),
      ),
    );
  }
}

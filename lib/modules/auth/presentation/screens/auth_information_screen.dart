import 'package:accounting_app/modules/auth/presentation/widgets/form_information_widget.dart';
import 'package:flutter/material.dart';

class AuthInformationScreen extends StatelessWidget {
  static const String name = 'auth-information-screen';

  const AuthInformationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(15, 40, 15, 0),
        child: Column(
          children: [
            Stack(
              alignment: AlignmentDirectional.topCenter,
              children: [
                Image.asset(
                  'assets/auth/auth-information.jpg',
                  width: MediaQuery.of(context).size.width * 0.85,
                ),
                const Positioned(
                  bottom: 0,
                  child: Text(
                    '¡Bienvenido!',
                    style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            const FormInformationWidget()
          ],
        ),
      ),
    );
  }
}

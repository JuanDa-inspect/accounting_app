import 'package:accounting_app/modules/auth/presentation/widgets/form_register_widget.dart';
import 'package:flutter/material.dart';

class RegisterScreen extends StatelessWidget {
  static const String name = 'register-screen';

  const RegisterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(15, 20, 15, 0),
      child: Column(
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Image.asset(
              'assets/auth/register.png',
              width: MediaQuery.of(context).size.width * 0.5,
            ),
          ),
          const Text(
            'Registrate',
            style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 30),
          const FormRegisterWidget()
        ],
      ),
    );
  }
}

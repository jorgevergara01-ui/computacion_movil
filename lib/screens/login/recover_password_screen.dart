import 'package:flutter/material.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';

class RecoverPasswordScreen extends StatefulWidget {
  const RecoverPasswordScreen({super.key});

  @override
  State<RecoverPasswordScreen> createState() => _RecoverPasswordScreenState();
}

class _RecoverPasswordScreenState extends State<RecoverPasswordScreen> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Recuperar Contraseña"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomTextField(
              controller: emailController,
              labelText: "Correo electrónico",
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 16),
            CustomButton(
              text: "Enviar enlace de recuperación",
              onPressed: () {
                // Aquí iría la lógica de recuperación
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Enlace enviado al correo")),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

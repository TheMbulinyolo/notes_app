import 'package:flutter/material.dart';

class ConfirmNewPasswordField extends StatelessWidget {
  final TextEditingController controller;
  final String newPassword ;
  const ConfirmNewPasswordField({super.key, required this.controller, required this.newPassword });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: const InputDecoration(
        labelText: "Confirmer le nouveau mot de passe",
      ),
      validator: (value) {
        if (value != newPassword) return "Les mots de passe ne correspondent pas";
        return null;
      },
    );
  }
}
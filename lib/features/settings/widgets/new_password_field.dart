import 'package:flutter/material.dart';

class NewPasswordField extends StatelessWidget {
  final TextEditingController controller ;
  const NewPasswordField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: const InputDecoration(
        labelText: "Nouveau mot de passe",
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Champ requis";
        if (value.length < 4) return "Minimum 4 caractères";
        return null;
      },
    );
  }
}
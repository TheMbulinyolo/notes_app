import 'package:flutter/material.dart';

class OriginPasswordField extends StatelessWidget {
  final TextEditingController controller ;
  const OriginPasswordField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: const InputDecoration(
        labelText: "Mot de passe actuel",
      ),
      validator: (value) {
        if (value == null || value.isEmpty) return "Champ requis";
        return null;
      },
    );
  }
}
import 'package:flutter/material.dart';

class PasswordField extends StatelessWidget {
  final TextEditingController controller ;
  const PasswordField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: "Mot de passe "
      ),
      validator: (value) => value!.length < 6 ? "Le mot de passe  doit avoir aumoins 6 caractères " : null,
    );
  }
}
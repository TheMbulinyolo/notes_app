import 'package:flutter/material.dart';

class RepasswordField extends StatelessWidget {
  final TextEditingController controller ;
  final String originPassword ;
  const RepasswordField({super.key, required this.controller, required this.originPassword});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      obscureText: true,
      decoration: InputDecoration(
        labelText: "Etres à nouvaux le mot de passe "
      ),
      validator: (value) => value != originPassword ? "Les mots de passes ne correspondent pas" : null,
    );
  }
}
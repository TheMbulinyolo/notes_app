import 'package:flutter/material.dart';

class UsernameField extends StatelessWidget {
  final TextEditingController controller ;
  const UsernameField({super.key , required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller:  controller,
      decoration:  InputDecoration(
        labelText: "Nom d'utilisateur "
      ),
      validator: (value) => value!.isEmpty ? "Nom d'utilisateur requis" : null,
    );
  }
}
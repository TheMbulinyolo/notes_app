import 'package:flutter/material.dart';

class TitleField extends StatelessWidget {
  final TextEditingController controller ;
  const TitleField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(labelText: "Titre"),
    );
  }
}
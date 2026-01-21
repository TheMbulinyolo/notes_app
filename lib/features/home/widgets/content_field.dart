import 'package:flutter/material.dart';

class ContentField extends StatelessWidget {
  final TextEditingController controller ;
  const ContentField({super.key, required this.controller});

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(labelText: "Contenu"),
      maxLines: 5,
    );
  }
}
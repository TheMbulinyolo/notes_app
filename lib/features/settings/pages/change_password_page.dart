import 'package:flutter/material.dart';
import 'package:notes_app/features/settings/widgets/change_password_button.dart';
import 'package:notes_app/features/settings/widgets/confirm_new_password_field.dart';
import 'package:notes_app/features/settings/widgets/new_password_field.dart';
import 'package:notes_app/features/settings/widgets/origin_password_field.dart';
import '../../../data/database_helper.dart';
import '../../../data/models/auth/user_model.dart';

class ChangePasswordPage extends StatefulWidget {
  final User user; 
  const ChangePasswordPage({super.key, required this.user});

  @override
  State<ChangePasswordPage> createState() => _ChangePasswordPageState();
}

class _ChangePasswordPageState extends State<ChangePasswordPage> {
  final _formKey = GlobalKey<FormState>();
  final currentController = TextEditingController();
  final newController = TextEditingController();
  final confirmController = TextEditingController();

  @override
  void dispose() {
    currentController.dispose();
    newController.dispose();
    confirmController.dispose();
    super.dispose();
  }

  void _changePassword() async {
    if (!_formKey.currentState!.validate()) return;

    final current = currentController.text;
    final newPassword = newController.text;

    // Vérifier que le mot de passe actuel est correct
    if (current != widget.user.password) {
      _showMessage("Mot de passe actuel incorrect");
      return;
    }

    // Mettre à jour l'utilisateur
    final updatedUser = User(
      id: widget.user.id,
      username: widget.user.username,
      password: newPassword,
    );

    final success = await DatabaseHelper.instance.updateUser(updatedUser);
    if (success > 0) {
      _showMessage("Mot de passe modifié avec succès");
      Navigator.pop(context);
    } else {
      _showMessage("Erreur lors de la modification");
    }
  }

  void _showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Changer le mot de passe")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              OriginPasswordField(controller: currentController),
              const SizedBox(height: 16),
              NewPasswordField(controller: newController),
              const SizedBox(height: 16),
              ConfirmNewPasswordField(controller: confirmController, newPassword: newController.text),
              const SizedBox(height: 24),
              ChangePasswordButton(onPressed: _changePassword)
            ],
          ),
        ),
      ),
    );
  }
}

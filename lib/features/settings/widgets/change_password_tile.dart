import 'package:flutter/material.dart';
import 'package:notes_app/data/database_helper.dart';
import 'package:notes_app/data/models/auth/user_model.dart';
import 'package:notes_app/features/settings/pages/change_password_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ChangePasswordTile extends StatelessWidget {
  const ChangePasswordTile({super.key});

  Future<User?> _getCurrentUser() async {
    final prefs = await SharedPreferences.getInstance();
    final id = prefs.getInt('current_user_id');
    if (id == null) return null;

    return await DatabaseHelper.instance.getUserById(id);
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.lock_outline),
      title: const Text("Changer le mot de passe"),
      trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      onTap: () async {
        final currentUser = await _getCurrentUser();

        if (currentUser == null) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Utilisateur non trouvé")),
          );
          return;
        }

        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ChangePasswordPage(user: currentUser),
          ),
        );
      },
    );
  }
}

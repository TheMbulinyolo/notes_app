import 'package:flutter/material.dart';
import 'package:notes_app/data/database_helper.dart';
import 'package:notes_app/features/auth/pages/singin_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DeleteAccountTile extends StatelessWidget {
  const DeleteAccountTile({super.key});

  Future<void> _deleteAll(BuildContext context) async {
    // Supprimer toutes les notes
    await DatabaseHelper.instance.deleteAllNotes();

    // Supprimer tous les utilisateurs
    await DatabaseHelper.instance.deleteUser();

    // Supprimer l'utilisateur courant stocké
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user_id');

    // Rediriger vers login
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => SinginPage()),
      (route) => false,
    );

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Tous les comptes et notes ont été supprimés")),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.delete_forever, color: Colors.red),
      title: const Text(
        "Supprimer le compte",
        style: TextStyle(color: Colors.red),
      ),
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Confirmation"),
            content: const Text(
              "Cette action est irréversible. Voulez-vous vraiment supprimer tous les comptes et notes ?",
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Annuler"),
              ),
              TextButton(
                onPressed: () async {
                  Navigator.pop(context); // fermer la dialog
                  await _deleteAll(context);
                },
                child: const Text(
                  "Supprimer",
                  style: TextStyle(color: Colors.red),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

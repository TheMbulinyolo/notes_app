import 'package:flutter/material.dart';
import 'package:notes_app/features/auth/pages/login_page.dart';

class LogoutTile extends StatelessWidget {
  const LogoutTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: const Icon(Icons.logout, color: Colors.orange),
      title: const Text("Déconnexion"),
      onTap: () {
        showDialog(
          context: context,
          builder: (_) => AlertDialog(
            title: const Text("Déconnexion"),
            content: const Text("Voulez-vous vous déconnecter ?"),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text("Annuler"),
              ),
              TextButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => LoginPage()),
                  );
                },
                child: const Text("Se déconnecter"),
              ),
            ],
          ),
        );
      },
    );
  }
}

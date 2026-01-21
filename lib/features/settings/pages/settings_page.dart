import 'package:flutter/material.dart';
import '../widgets/delete_account_tile.dart';
import '../widgets/change_password_tile.dart';
import '../widgets/logout_tile.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Paramètres"),
      ),
      body: ListView(
        children: const [
          ChangePasswordTile(),
          DeleteAccountTile(),
          Divider(),
          LogoutTile(),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:notes_app/data/database_helper.dart';
import 'package:notes_app/features/auth/pages/login_page.dart';
import 'package:notes_app/features/auth/pages/singin_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppStart extends StatefulWidget {
  const AppStart({super.key});

  @override
  State<AppStart> createState() => _AppStartState();
}

class _AppStartState extends State<AppStart> {
  bool? hasUser;

  @override
  void initState() {
    super.initState();
    checkUser();
  }

  void checkUser() async {
    final prefs = await SharedPreferences.getInstance();
    final currentId = prefs.getInt('current_user_id');

    if (currentId != null) {
      // utilisateur déjà connecté → Login
      setState(() => hasUser = true);
    } else {
      // vérifier si base contient au moins 1 utilisateur
      final exists = await DatabaseHelper.instance.hasUser();
      setState(() => hasUser = exists ? true : false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (hasUser == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator()),
      );
    }

    // Si aucun utilisateur → SinginPage
    if (!hasUser!) return const SinginPage();

    // Sinon → LoginPage
    return const LoginPage();
  }
}

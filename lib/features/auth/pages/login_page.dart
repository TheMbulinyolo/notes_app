import 'package:flutter/material.dart';
import 'package:notes_app/features/auth/widgets/login_button.dart';
import 'package:notes_app/features/auth/widgets/password_field.dart';
import 'package:notes_app/features/auth/widgets/username_field.dart';
import 'package:notes_app/data/database_helper.dart';
import 'package:notes_app/data/models/auth/user_model.dart';
import 'package:notes_app/features/home/pages/note_list_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  Future<void> setCurrentUser(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('current_user_id', userId);
  }

  void _submit() async {
    if (_formKey.currentState!.validate()) {
      final username = usernameController.text.trim();
      final password = passwordController.text;

      final isAuthenticated =
          await DatabaseHelper.instance.login(username, password);

      if (isAuthenticated) {

        final User? user =
            await DatabaseHelper.instance.getUserByUsername(username);

        if (user != null) {

          await setCurrentUser(user.id!);

          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => NotesListPage()),
          );
        } else {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Erreur: utilisateur introuvable")),
          );
        }
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text("Identifiants incorrects")),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minHeight: MediaQuery.of(context).size.height -
                  MediaQuery.of(context).padding.vertical,
            ),
            child: IntrinsicHeight(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 12),
                  Image.asset(
                    "assets/images/logo.png",
                    height: 180,
                    fit: BoxFit.contain,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    "WHERE IDEAS CONNECT",
                    style: theme.textTheme.labelLarge?.copyWith(
                      letterSpacing: 1.5,
                      color: Colors.black.withOpacity(0.65),
                    ),
                  ),
                  const SizedBox(height: 28),
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        UsernameField(controller: usernameController),
                        const SizedBox(height: 14),
                        PasswordField(controller: passwordController),
                        const SizedBox(height: 18),
                        LoginButton(onPressed: _submit),
                      ],
                    ),
                  ),
                  const Spacer(),
                  const SizedBox(height: 8),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

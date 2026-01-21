import 'package:flutter/material.dart';
import 'package:notes_app/data/database_helper.dart';
import 'package:notes_app/data/models/auth/user_model.dart';
import 'package:notes_app/features/auth/widgets/password_field.dart';
import 'package:notes_app/features/auth/widgets/repassword_field.dart';
import 'package:notes_app/features/auth/widgets/singin_button.dart';
import 'package:notes_app/features/auth/widgets/username_field.dart';
import 'package:notes_app/features/home/pages/note_list_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SinginPage extends StatefulWidget {
  const SinginPage({super.key});

  @override
  State<SinginPage> createState() => _SinginPageState();
}

class _SinginPageState extends State<SinginPage> {
  final _formKey = GlobalKey<FormState>();
  final usernameController = TextEditingController();
  final passwordController = TextEditingController();
  final repasswordController = TextEditingController();

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    repasswordController.dispose();
    super.dispose();
  }

  Future<void> _setCurrentUser(int userId) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('current_user_id', userId);
  }

  void _submit() async {
    if (!_formKey.currentState!.validate()) return;

    final username = usernameController.text.trim();
    final password = passwordController.text;
    final repassword = repasswordController.text;

    if (password != repassword) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Les mots de passe ne correspondent pas")),
      );
      return;
    }

    final existingUser = await DatabaseHelper.instance.getUserByUsername(username);
    if (existingUser != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Nom d'utilisateur déjà utilisé")),
      );
      return;
    }

    final user = User(username: username, password: password);
    final success = await DatabaseHelper.instance.insertUser(user);

    if (success) {
      final newUser = await DatabaseHelper.instance.getUserByUsername(username);
      if (newUser != null) {
        await _setCurrentUser(newUser.id!);

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => NotesListPage()),
        );
      }
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Erreur lors de la création de l'utilisateur")),
      );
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
                        RepasswordField(
                          controller: repasswordController,
                          originPassword: passwordController.text,
                        ),
                        const SizedBox(height: 18),
                        SinginButton(onPressed: _submit),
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

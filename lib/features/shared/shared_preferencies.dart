import 'package:shared_preferences/shared_preferences.dart';
import 'package:notes_app/data/models/auth/user_model.dart';
import 'package:notes_app/data/database_helper.dart';

Future<void> setCurrentUser(int id) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setInt('current_user_id', id);
}

Future<User?> getCurrentUser() async {
  final prefs = await SharedPreferences.getInstance();
  final id = prefs.getInt('current_user_id');
  if (id == null) return null;
  return await DatabaseHelper.instance.getUserById(id);
}

Future<void> logout() async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.remove('current_user_id');
}

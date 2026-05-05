import 'package:shared_preferences/shared_preferences.dart';

class PreferencesHelper {
  static SharedPreferences? preferences;

  static Future<void> init() async {
    preferences = await SharedPreferences.getInstance();
  }

  static saveUserRole(String role) async =>
      await preferences?.setString('USER ROLE', role);

  static String? getUserRole() => preferences?.getString('USER ROLE');

  static clearToLogout() => preferences?.clear();
}

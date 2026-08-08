import 'package:flutter_student_data/models/user_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SharedPrefService {
  Future<void> saveUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", user.name);
    await prefs.setString("username", user.username);
    await prefs.setString("email", user.email);
    await prefs.setString("password", user.password);

    await prefs.setString("phone", user.phone);
    await prefs.setString("department", user.department);
    await prefs.setString("semester", user.semester);
    await prefs.setString("studentId", user.studentId);
  }

  Future<UserModel?> getUser() async {
    final prefs = await SharedPreferences.getInstance();

    final name = prefs.getString("name");
    final username = prefs.getString("username");
    final email = prefs.getString("email");
    final password = prefs.getString("password");

    final phone = prefs.getString("phone");
    final department = prefs.getString("department");
    final semester = prefs.getString("semester");
    final studentId = prefs.getString("studentId");

    if (name == null ||
        username == null ||
        email == null ||
        password == null ||
        phone == null ||
        department == null ||
        semester == null ||
        studentId == null) {
      return null;
    }

    return UserModel(
      name: name,
      username: username,
      email: email,
      password: password,
      phone: phone,
      department: department,
      semester: semester,
      studentId: studentId,
    );
  }

  Future<void> updateUser(UserModel user) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("name", user.name);
    await prefs.setString("username", user.username);
    await prefs.setString("email", user.email);
    await prefs.setString("password", user.password);

    await prefs.setString("phone", user.phone);
    await prefs.setString("department", user.department);
    await prefs.setString("semester", user.semester);
    await prefs.setString("studentId", user.studentId);
  }

  Future<void> saveLoginStatus(bool value) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool("isLoggedIn", value);
  }

  Future<bool> getLoginStatus() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool("isLoggedIn") ?? false;
  }

  Future<void> saveRememberMe(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("rememberMe", value);
  }

  Future<bool> getRememberMe() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool("rememberMe") ?? false;
  }

  Future saveFirstTime(bool value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setBool("isFirstTime", value);
  }

  Future getFirstTime() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getBool("isFirstTime") ?? true;
  }

  Future<void> saveTheme(String value) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("theme", value);
  }

  Future<String> getTheme() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("theme") ?? "system";
  }

  Future<void> saveLanguage(String language) async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.setString("language", language);
  }

  Future<String> getLanguage() async {
    final prefs = await SharedPreferences.getInstance();

    return prefs.getString("language") ?? "en";
  }

  Future<void> clearAll() async {
    final prefs = await SharedPreferences.getInstance();

    await prefs.clear();
  }
}

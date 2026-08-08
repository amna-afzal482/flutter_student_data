import 'package:flutter/material.dart';
import 'package:flutter_student_data/models/user_model.dart';
import 'package:flutter_student_data/services/shared_pref_services.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key});

  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final passwordController = TextEditingController();
  final confirmController = TextEditingController();

  Future<void> updatePassword() async {
    if (passwordController.text != confirmController.text) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Passwords do not match")));

      return;
    }

    UserModel? user = await SharedPrefService().getUser();

    if (user == null) return;

    UserModel updatedUser = UserModel(
      name: user.name,
      username: user.username,
      email: user.email,
      password: passwordController.text.trim(),
      phone: user.phone,
      department: user.department,
      semester: user.semester,
      studentId: user.studentId,
    );

    await SharedPrefService().updateUser(updatedUser);

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Password Updated Successfully")),
    );

    Navigator.popUntil(context, (route) => route.isFirst);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Reset Password")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "New Password",
                prefixIcon: Icon(Icons.lock),
              ),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: confirmController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: "Confirm Password",
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton(
              onPressed: updatePassword,
              child: const Text("Update Password"),
            ),
          ],
        ),
      ),
    );
  }
}

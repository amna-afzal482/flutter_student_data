import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_button.dart';
import 'package:flutter_student_data/custom_widgets/custom_textfield.dart';
import 'package:flutter_student_data/models/user_model.dart';
import 'package:flutter_student_data/screens/login_screen.dart';
import 'package:flutter_student_data/services/shared_pref_services.dart';
import 'package:flutter_student_data/validations/validators.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final phoneController = TextEditingController();
  final departmentController = TextEditingController();
  final semesterController = TextEditingController();
  final studentIdController = TextEditingController();

  bool agreeTerms = false;

  bool obscurePassword = true;
  bool obscureConfirmPassword = true;

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    phoneController.dispose();
    departmentController.dispose();
    semesterController.dispose();
    studentIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sign Up"), centerTitle: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 10),

                const Center(
                  child: Text(
                    "Create Account",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 8),

                const Center(
                  child: Text(
                    "Create your account to continue",
                    style: TextStyle(color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 30),

                CustomTextField(
                  controller: nameController,
                  hintText: "Full Name",
                  icon: Icons.person,
                  validator: Validators.validateName,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: usernameController,
                  hintText: "Username",
                  icon: Icons.person_outline,
                  validator: Validators.validateUsername,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: emailController,
                  hintText: "Email",
                  icon: Icons.email,
                  validator: Validators.validateEmail,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: passwordController,
                  hintText: "Password",
                  icon: Icons.lock,
                  validator: Validators.validatePassword,
                  obscureText: obscurePassword,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: confirmPasswordController,
                  hintText: "Confirm Password",
                  icon: Icons.lock_outline,
                  validator: null,
                  obscureText: obscureConfirmPassword,
                ),
                const SizedBox(height: 20),

                CustomTextField(
                  controller: phoneController,
                  hintText: "Phone Number",
                  icon: Icons.phone,
                  validator: Validators.validatePhone,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: departmentController,
                  hintText: "Department",
                  icon: Icons.school,
                  validator: Validators.validateDepartment,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: semesterController,
                  hintText: "Semester",
                  icon: Icons.menu_book,
                  validator: Validators.validateSemester,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: studentIdController,
                  hintText: "Student ID",
                  icon: Icons.badge,
                  validator: Validators.validateStudentId,
                  obscureText: false,
                ),

                const SizedBox(height: 10),

                CheckboxListTile(
                  value: agreeTerms,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text("I agree to Terms & Conditions"),
                  onChanged: (value) {
                    setState(() {
                      agreeTerms = value!;
                    });
                  },
                ),

                const SizedBox(height: 20),

                CustomButton(
                  title: "Create Account",
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    if (passwordController.text !=
                        confirmPasswordController.text) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Passwords do not match")),
                      );

                      return;
                    }

                    if (!agreeTerms) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Please accept Terms & Conditions"),
                        ),
                      );

                      return;
                    }

                    UserModel user = UserModel(
                      name: nameController.text.trim(),
                      username: usernameController.text.trim(),
                      email: emailController.text.trim(),
                      password: passwordController.text.trim(),
                      phone: phoneController.text.trim(),
                      department: departmentController.text.trim(),
                      semester: semesterController.text.trim(),
                      studentId: studentIdController.text.trim(),
                    );

                    await SharedPrefService().saveUser(user);

                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text("Account Created Successfully"),
                      ),
                    );

                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

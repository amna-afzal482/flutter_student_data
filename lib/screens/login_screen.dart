import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_button.dart';
import 'package:flutter_student_data/custom_widgets/custom_textfield.dart';
import 'package:flutter_student_data/models/user_model.dart';
import 'package:flutter_student_data/screens/bottom_nav_bar_screen.dart';
import 'package:flutter_student_data/screens/forget_password_screen.dart';
import 'package:flutter_student_data/screens/home_screen.dart';
import 'package:flutter_student_data/screens/sign_up_screen.dart';
import 'package:flutter_student_data/services/shared_pref_services.dart';
import 'package:flutter_student_data/validations/validators.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();

  final usernameController = TextEditingController();
  final passwordController = TextEditingController();

  bool rememberMe = false;
  bool obscurePassword = true;

  @override
  void dispose() {
    usernameController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login"), centerTitle: true),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Form(
            key: _formKey,

            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,

              children: [
                const SizedBox(height: 30),

                const Center(
                  child: Text(
                    "Welcome Back 👋",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                ),

                const SizedBox(height: 10),

                const Center(
                  child: Text(
                    "Login to continue",
                    style: TextStyle(color: Colors.grey, fontSize: 16),
                  ),
                ),

                const SizedBox(height: 40),

                CustomTextField(
                  controller: usernameController,
                  hintText: "Username",
                  icon: Icons.person,
                  validator: Validators.validateUsername,
                  obscureText: false,
                ),

                const SizedBox(height: 20),

                CustomTextField(
                  controller: passwordController,
                  hintText: "Password",
                  icon: Icons.lock,
                  validator: Validators.validatePassword,
                  obscureText: obscurePassword,

                  suffixIcon: IconButton(
                    icon: Icon(
                      obscurePassword ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: () {
                      setState(() {
                        obscurePassword = !obscurePassword;
                      });
                    },
                  ),
                ),

                const SizedBox(height: 10),

                CheckboxListTile(
                  value: rememberMe,
                  contentPadding: EdgeInsets.zero,
                  controlAffinity: ListTileControlAffinity.leading,
                  title: const Text("Remember Me"),
                  onChanged: (value) {
                    setState(() {
                      rememberMe = value!;
                    });
                  },
                ),

                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const ForgotPasswordScreen(),
                        ),
                      );
                    },
                    child: const Text("Forgot Password?"),
                  ),
                ),

                const SizedBox(height: 20),

                CustomButton(
                  title: "Login",
                  onPressed: () async {
                    if (!_formKey.currentState!.validate()) {
                      return;
                    }

                    UserModel? savedUser = await SharedPrefService().getUser();

                    if (savedUser == null) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("No account found")),
                      );

                      return;
                    }

                    if (savedUser.username == usernameController.text.trim() &&
                        savedUser.password == passwordController.text.trim()) {
                      await SharedPrefService().saveLoginStatus(true);

                      await SharedPrefService().saveRememberMe(rememberMe);

                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text("Login Successful")),
                      );

                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const BottomNavBarScreen(),
                        ),
                      );
                    } else {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text("Invalid Username or Password"),
                        ),
                      );
                    }
                  },
                ),

                const SizedBox(height: 20),

                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text("Don't have an account?"),

                    TextButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const SignupScreen(),
                          ),
                        );
                      },
                      child: const Text("Sign Up"),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

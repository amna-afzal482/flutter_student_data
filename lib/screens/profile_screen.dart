import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_button.dart';
import 'package:flutter_student_data/custom_widgets/custom_widget_profile/profile_header.dart';
import 'package:flutter_student_data/custom_widgets/custom_widget_profile/profile_info_card.dart';
import 'package:flutter_student_data/models/user_model.dart';
import 'package:flutter_student_data/services/shared_pref_services.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  UserModel? user;

  bool isEditing = false;

  final nameController = TextEditingController();
  final usernameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final departmentController = TextEditingController();
  final semesterController = TextEditingController();
  final studentIdController = TextEditingController();

  @override
  void initState() {
    super.initState();
    getUser();
  }

  Future<void> getUser() async {
    user = await SharedPrefService().getUser();

    if (user != null) {
      nameController.text = user!.name;
      usernameController.text = user!.username;
      emailController.text = user!.email;
      phoneController.text = user!.phone;
      departmentController.text = user!.department;
      semesterController.text = user!.semester;
      studentIdController.text = user!.studentId;
    }

    setState(() {});
  }

  Future<void> saveChanges() async {
    if (user == null) return;

    UserModel updatedUser = UserModel(
      name: nameController.text.trim(),
      username: usernameController.text.trim(),
      email: emailController.text.trim(),
      password: user!.password,
      phone: phoneController.text.trim(),
      department: departmentController.text.trim(),
      semester: semesterController.text.trim(),
      studentId: studentIdController.text.trim(),
    );

    await SharedPrefService().updateUser(updatedUser);

    setState(() {
      user = updatedUser;
      isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Profile Updated Successfully")),
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    usernameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    departmentController.dispose();
    semesterController.dispose();
    studentIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (user == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: const Color(0xffF5F6FA),

      appBar: AppBar(
        backgroundColor: const Color(0xff5B3DF5),
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text("My Profile"),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.only(top: 20, bottom: 30),
              decoration: const BoxDecoration(
                color: Color(0xff5B3DF5),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(35),
                  bottomRight: Radius.circular(35),
                ),
              ),

              child: ProfileHeader(user: user!),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: ProfileInfoCard(
                isEditing: isEditing,
                nameController: nameController,
                usernameController: usernameController,
                emailController: emailController,
                phoneController: phoneController,
                departmentController: departmentController,
                semesterController: semesterController,
                studentIdController: studentIdController,
              ),
            ),

            const SizedBox(height: 25),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      title: "Edit",
                      onPressed: () {
                        setState(() {
                          isEditing = true;
                        });
                      },
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: CustomButton(
                      title: "Save",
                      onPressed: () async {
                        if (nameController.text.trim().isEmpty ||
                            usernameController.text.trim().isEmpty ||
                            emailController.text.trim().isEmpty ||
                            phoneController.text.trim().isEmpty ||
                            departmentController.text.trim().isEmpty ||
                            semesterController.text.trim().isEmpty ||
                            studentIdController.text.trim().isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text("Please fill all fields"),
                            ),
                          );

                          return;
                        }

                        await saveChanges();
                      },
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

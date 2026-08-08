import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_widget_profile/profile_textfield.dart';
import 'package:flutter_student_data/validations/validators.dart';

class ProfileInfoCard extends StatelessWidget {
  final bool isEditing;

  final TextEditingController nameController;
  final TextEditingController usernameController;
  final TextEditingController emailController;
  final TextEditingController phoneController;
  final TextEditingController departmentController;
  final TextEditingController semesterController;
  final TextEditingController studentIdController;

  const ProfileInfoCard({
    super.key,
    required this.isEditing,
    required this.nameController,
    required this.usernameController,
    required this.emailController,
    required this.phoneController,
    required this.departmentController,
    required this.semesterController,
    required this.studentIdController,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            CustomProfileTextField(
              controller: nameController,
              hintText: "Full Name",
              icon: Icons.person,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validateName,
            ),

            const SizedBox(height: 15),

            CustomProfileTextField(
              controller: usernameController,
              hintText: "Username",
              icon: Icons.account_circle_outlined,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validateUsername,
            ),

            const SizedBox(height: 15),

            CustomProfileTextField(
              controller: emailController,
              hintText: "Email",
              icon: Icons.email_outlined,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validateEmail,
            ),

            const SizedBox(height: 15),

            CustomProfileTextField(
              controller: phoneController,
              hintText: "Phone Number",
              icon: Icons.phone_outlined,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validatePhone,
            ),

            const SizedBox(height: 15),

            CustomProfileTextField(
              controller: departmentController,
              hintText: "Department",
              icon: Icons.school_outlined,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validateDepartment,
            ),

            const SizedBox(height: 15),

            CustomProfileTextField(
              controller: semesterController,
              hintText: "Semester",
              icon: Icons.menu_book_outlined,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validateSemester,
            ),

            const SizedBox(height: 15),

            CustomProfileTextField(
              controller: studentIdController,
              hintText: "Student ID",
              icon: Icons.badge_outlined,
              obscureText: false,
              enabled: isEditing,
              validator: Validators.validateStudentId,
            ),
          ],
        ),
      ),
    );
  }
}

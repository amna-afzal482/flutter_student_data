import 'package:flutter/material.dart';
import 'package:flutter_student_data/models/user_model.dart';

class SettingsProfileCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onTap;

  const SettingsProfileCard({
    super.key,
    required this.user,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: onTap,
      child: Card(
        elevation: 3,
        shadowColor: Colors.black12,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(18),
          child: Row(
            children: [
              /// Avatar
              Container(
                height: 70,
                width: 70,
                decoration: const BoxDecoration(
                  color: Color(0xff5B3DF5),
                  shape: BoxShape.circle,
                ),
                child: const Icon(Icons.person, color: Colors.white, size: 40),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      user.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      user.email,
                      style: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.deepPurple.withOpacity(.10),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        "Student ID : ${user.studentId}",
                        style: const TextStyle(
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.w600,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Container(
                height: 45,
                width: 45,
                decoration: BoxDecoration(
                  color: Colors.deepPurple.withOpacity(.10),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.deepPurple,
                  size: 18,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

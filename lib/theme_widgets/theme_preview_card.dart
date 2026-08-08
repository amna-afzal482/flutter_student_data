import 'package:flutter/material.dart';

class ThemePreviewCard extends StatelessWidget {
  final String selectedTheme;

  const ThemePreviewCard({super.key, required this.selectedTheme});

  @override
  Widget build(BuildContext context) {
    final bool isDark = selectedTheme == "dark";

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: isDark ? const Color(0xff1F1F1F) : Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.deepPurple.withOpacity(.25)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.08),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Preview",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : Colors.black,
            ),
          ),

          const SizedBox(height: 18),

          Container(
            padding: const EdgeInsets.all(15),
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: const [
                CircleAvatar(
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, color: Colors.deepPurple),
                ),

                SizedBox(width: 12),

                Expanded(
                  child: Text(
                    "Hello, Amna 👋",
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                ),

                Icon(Icons.notifications_none, color: Colors.white),
              ],
            ),
          ),

          const SizedBox(height: 18),

          Container(
            height: 55,
            decoration: BoxDecoration(
              color: isDark ? const Color(0xff2C2C2C) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(14),
            ),
            child: Row(
              children: [
                const SizedBox(width: 15),

                Icon(Icons.school, color: Colors.deepPurple),

                const SizedBox(width: 10),

                Text(
                  "Student Dashboard",
                  style: TextStyle(
                    color: isDark ? Colors.white : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          Row(
            children: [
              Expanded(
                child: Container(
                  height: 65,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xff2C2C2C)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.menu_book,
                    color: Colors.deepPurple,
                    size: 30,
                  ),
                ),
              ),

              const SizedBox(width: 12),

              Expanded(
                child: Container(
                  height: 65,
                  decoration: BoxDecoration(
                    color: isDark
                        ? const Color(0xff2C2C2C)
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.assignment,
                    color: Colors.deepPurple,
                    size: 30,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

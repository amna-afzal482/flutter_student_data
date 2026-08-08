import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_button.dart';

import 'package:flutter_student_data/theme_widgets/theme_header.dart';
import 'package:flutter_student_data/theme_widgets/theme_option_card.dart';
import 'package:flutter_student_data/theme_widgets/theme_preview_card.dart';

class ThemeScreen extends StatefulWidget {
  const ThemeScreen({super.key});

  @override
  State<ThemeScreen> createState() => _ThemeScreenState();
}

class _ThemeScreenState extends State<ThemeScreen> {
  late String selectedTheme;

  @override
  void initState() {
    super.initState();

    selectedTheme = "light";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// Header
            const ThemeHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ThemePreviewCard(selectedTheme: selectedTheme),

                    const SizedBox(height: 25),

                    const Text(
                      "Theme Options",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    ThemeOptionCard(
                      title: "Light Mode",
                      subtitle: "Bright and clean appearance",
                      icon: Icons.light_mode,
                      value: "light",
                      groupValue: selectedTheme,

                      onTap: () {
                        setState(() {
                          selectedTheme = "light";
                        });
                      },
                    ),

                    ThemeOptionCard(
                      title: "Dark Mode",
                      subtitle: "Comfortable in low light",
                      icon: Icons.dark_mode,
                      value: "dark",
                      groupValue: selectedTheme,

                      onTap: () {
                        setState(() {
                          selectedTheme = "dark";
                        });
                      },
                    ),

                    ThemeOptionCard(
                      title: "System Default",
                      subtitle: "Follow your device settings",
                      icon: Icons.phone_android,
                      value: "system",
                      groupValue: selectedTheme,

                      onTap: () {
                        setState(() {
                          selectedTheme = "system";
                        });
                      },
                    ),

                    const SizedBox(height: 30),

                    CustomButton(
                      title: "Save Theme",

                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text("Theme changed to $selectedTheme"),
                          ),
                        );

                        Navigator.pop(context);
                      },
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

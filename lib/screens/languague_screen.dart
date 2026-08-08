import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_button.dart';

import 'package:flutter_student_data/languague_widget/language_header.dart';
import 'package:flutter_student_data/languague_widget/language_option_card.dart';
import 'package:flutter_student_data/languague_widget/languague_preview_card.dart';

class LanguageScreen extends StatefulWidget {
  const LanguageScreen({super.key});

  @override
  State<LanguageScreen> createState() => _LanguageScreenState();
}

class _LanguageScreenState extends State<LanguageScreen> {
  late String selectedLanguage;

  @override
  void initState() {
    super.initState();

    selectedLanguage = "en";
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            /// Header
            const LanguageHeader(),

            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    LanguagePreviewCard(selectedLanguage: selectedLanguage),

                    const SizedBox(height: 25),

                    const Text(
                      "Language Options",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 15),

                    LanguageOptionCard(
                      title: "English",
                      subtitle: "English Language",
                      languageCode: "en",
                      groupValue: selectedLanguage,
                      icon: Icons.language,
                      onTap: () {
                        setState(() {
                          selectedLanguage = "en";
                        });
                      },
                    ),

                    LanguageOptionCard(
                      title: "اردو",
                      subtitle: "Urdu Language",
                      languageCode: "ur",
                      groupValue: selectedLanguage,
                      icon: Icons.translate,
                      onTap: () {
                        setState(() {
                          selectedLanguage = "ur";
                        });
                      },
                    ),

                    LanguageOptionCard(
                      title: "Italiano",
                      subtitle: "Italian Language",
                      languageCode: "it",
                      groupValue: selectedLanguage,
                      icon: Icons.public,
                      onTap: () {
                        setState(() {
                          selectedLanguage = "it";
                        });
                      },
                    ),

                    const SizedBox(height: 30),

                    CustomButton(
                      title: "Save Language",
                      onPressed: () {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "Language changed to $selectedLanguage",
                            ),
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

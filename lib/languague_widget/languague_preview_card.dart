import 'package:flutter/material.dart';

class LanguagePreviewCard extends StatelessWidget {
  final String selectedLanguage;

  const LanguagePreviewCard({super.key, required this.selectedLanguage});

  @override
  Widget build(BuildContext context) {
    String languageName;
    String greeting;
    String buttonText;

    switch (selectedLanguage) {
      case "ur":
        languageName = "اردو";
        greeting = "خوش آمدید";
        buttonText = "لاگ ان";
        break;

      case "it":
        languageName = "Italiano";
        greeting = "Benvenuto";
        buttonText = "Accedi";
        break;

      default:
        languageName = "English";
        greeting = "Welcome";
        buttonText = "Login";
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.deepPurple.withOpacity(.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.05),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Current Language Preview",
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 18),

          Row(
            children: [
              const CircleAvatar(
                radius: 26,
                backgroundColor: Colors.deepPurple,
                child: Icon(Icons.language, color: Colors.white),
              ),

              const SizedBox(width: 14),

              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      languageName,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 5),

                    Text(
                      greeting,
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          Container(
            width: double.infinity,
            height: 48,
            decoration: BoxDecoration(
              color: Colors.deepPurple,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Center(
              child: Text(
                buttonText,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 17,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

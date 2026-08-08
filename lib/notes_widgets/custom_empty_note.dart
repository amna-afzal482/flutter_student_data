import 'package:flutter/material.dart';

class CustomEmptyNote extends StatelessWidget {
  const CustomEmptyNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              color: Colors.deepPurple.withOpacity(.08),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.note_alt_outlined,
              size: 65,
              color: Colors.deepPurple,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            "No Notes Found",
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 8),

          Text(
            "Create your first note",
            style: TextStyle(color: Colors.grey.shade600),
          ),
        ],
      ),
    );
  }
}

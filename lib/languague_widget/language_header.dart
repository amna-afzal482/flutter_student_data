import 'package:flutter/material.dart';

class LanguageHeader extends StatelessWidget {
  const LanguageHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.only(top: 18, left: 20, right: 20, bottom: 30),
      decoration: const BoxDecoration(
        color: Color(0xff5B3DF5),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(30),
          bottomRight: Radius.circular(30),
        ),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(30),
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(6),
                    child: Icon(Icons.arrow_back_ios_new, color: Colors.white),
                  ),
                ),

                const Spacer(),

                const Text(
                  "Language",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                const SizedBox(width: 30),
              ],
            ),

            const SizedBox(height: 28),

            const Text(
              "Choose Language",
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            Text(
              "Select your preferred app language.",
              style: TextStyle(
                color: Colors.white.withOpacity(.85),
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

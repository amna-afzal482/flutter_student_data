import 'package:flutter/material.dart';

class CustomTodayPlanCard extends StatelessWidget {
  const CustomTodayPlanCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Today's Plan",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),

                  const SizedBox(height: 8),

                  Text(
                    "You have 3 classes today",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),

            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: const Color(0xffF3F1FF),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(
                Icons.calendar_today_outlined,
                color: Color(0xff5A3FFF),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

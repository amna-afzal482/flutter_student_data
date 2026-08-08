import 'package:flutter/material.dart';
import 'package:flutter_student_data/custom_widgets/custom_home_dashboard_widgets/quick_access_grid_card.dart';
import 'package:flutter_student_data/data/quick_access_data.dart';

class QuickAccessGridviewScreen extends StatelessWidget {
  const QuickAccessGridviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Quick Access",
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ),

        const SizedBox(height: 15),

        GridView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: accessModel.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 20,
            mainAxisSpacing: 20,
            childAspectRatio: 0.9,
          ),
          itemBuilder: (context, index) {
            return QuickAccessGridCard(accessModel: accessModel[index]);
          },
        ),
      ],
    );
  }
}

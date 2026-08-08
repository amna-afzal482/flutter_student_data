import 'package:flutter/material.dart';
import 'package:flutter_student_data/models/quick_access_model.dart';

class QuickAccessGridCard extends StatelessWidget {
  final QuickAccessModel accessModel;

  const QuickAccessGridCard({super.key, required this.accessModel});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => accessModel.screen),
        );
      },
      child: Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              color: accessModel.color.withOpacity(0.15),
              borderRadius: BorderRadius.circular(18),
            ),
            child: Icon(accessModel.icon, color: accessModel.color, size: 30),
          ),

          const SizedBox(height: 8),

          Text(
            accessModel.name,
            style: const TextStyle(fontWeight: FontWeight.w500),
          ),
        ],
      ),
    );
  }
}

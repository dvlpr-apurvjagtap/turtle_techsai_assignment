import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';

class InfoCard extends StatelessWidget {
  final String title;
  final bool editable;
  final List<Widget> children;

  const InfoCard({
    super.key,
    required this.title,
    required this.children,
    this.editable = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 4)),
        ],
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontFamily: 'SpaceGrotesk',
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: AppColors.blackish,
                ),
              ),
              const Spacer(),
              if (editable)
                GestureDetector(
                  onTap: () {
                    // edit action
                  },
                  child: const Text(
                    "Edit",
                    style: TextStyle(
                      fontFamily: 'SpaceGrotesk',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: AppColors.blackish,
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Column(children: children),
        ],
      ),
    );
  }
}

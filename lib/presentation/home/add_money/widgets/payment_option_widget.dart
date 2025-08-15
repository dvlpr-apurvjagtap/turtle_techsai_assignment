import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';

class PaymentOptionWidget extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool hasArrow;

  const PaymentOptionWidget({
    super.key,
    required this.icon,
    required this.title,
    this.hasArrow = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.lightGray,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 8,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.blackish),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontFamily: 'SpaceGrotesk',
                fontWeight: FontWeight.w500,
                fontSize: 16,
                color: AppColors.blackish,
              ),
            ),
          ),
          if (hasArrow)
            Icon(Icons.arrow_forward_ios, size: 16, color: AppColors.grayText),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';
import 'package:turtle_techsai_assign/core/consts/app_images.dart';

class CardItemWidget extends StatelessWidget {
  final String title;
  final String number;
  final String colorKey;

  const CardItemWidget({
    super.key,
    required this.title,
    required this.number,
    required this.colorKey,
  });

  @override
  Widget build(BuildContext context) {
    Color cardColor;

    switch (colorKey) {
      case 'limeGreen':
        cardColor = AppColors.limeGreen;
        break;
      case 'black':
        cardColor = Colors.black87;
        break;
      default:
        cardColor = Colors.grey;
    }

    return Container(
      width: 280,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(
                "N.",
                style: TextStyle(
                  fontFamily: 'SpaceGrotesk',
                  fontWeight: FontWeight.bold,
                  fontSize: 28,
                  color: cardColor.computeLuminance() > 0.5
                      ? Colors.black
                      : Colors.white,
                ),
              ),
              const Spacer(),
              Image.asset(AppImages.profile, width: 30),
            ],
          ),
          const Spacer(),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontFamily: 'SpaceGrotesk',
                      fontWeight: FontWeight.w500,
                      fontSize: 16,
                      color: cardColor.computeLuminance() > 0.5
                          ? AppColors.grayText
                          : Colors.white,
                    ),
                  ),
                  Text(
                    number,
                    style: TextStyle(
                      fontFamily: 'SpaceGrotesk',
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                      color: cardColor.computeLuminance() > 0.5
                          ? AppColors.blackish
                          : Colors.white,
                    ),
                  ),
                ],
              ),
              const Spacer(),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.white,
                  foregroundColor: AppColors.blackish,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {},
                icon: Icon(Icons.visibility_outlined),
                label: Text(
                  "Details",
                  style: TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

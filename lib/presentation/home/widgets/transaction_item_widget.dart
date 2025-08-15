import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';

class TransactionItemWidget extends StatelessWidget {
  final String imageAsset;
  final String title;
  final String date;
  final String amount;
  final String cashback;

  const TransactionItemWidget({
    super.key,
    required this.imageAsset,
    required this.title,
    required this.date,
    required this.amount,
    required this.cashback,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: CircleAvatar(
        backgroundImage: AssetImage(imageAsset),
        radius: 24,
      ),
      title: Text(
        title,
        style: const TextStyle(
          fontFamily: 'SpaceGrotesk',
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: Text(
        date,
        style: const TextStyle(
          fontFamily: 'SpaceGrotesk',
          color: AppColors.grayText,
        ),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            amount,
            style: const TextStyle(
              fontFamily: 'SpaceGrotesk',
              fontWeight: FontWeight.bold,
              color: AppColors.blackish,
              fontSize: 16,
            ),
          ),
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: AppColors.limeGreen,
            ),
            padding: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Text(
              cashback,
              style: const TextStyle(
                fontFamily: 'SpaceGrotesk',
                fontWeight: FontWeight.w500,
                color: AppColors.blackish,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

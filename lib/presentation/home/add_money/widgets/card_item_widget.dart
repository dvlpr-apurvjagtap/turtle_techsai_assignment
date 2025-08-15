import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';

class CardItemWidget extends StatelessWidget {
  final Color color;
  final bool selected;
  final bool hasCheck;
  final String title;
  final String number;
  final Color? logoColor;
  final String? logoText;
  final bool isPartial;

  const CardItemWidget({
    super.key,
    required this.color,
    this.selected = false,
    this.hasCheck = false,
    required this.title,
    required this.number,
    this.logoColor,
    this.logoText,
    this.isPartial = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 140,

      height: 130,
      padding: const EdgeInsets.all(12),
      margin: isPartial ? const EdgeInsets.only(right: 16) : EdgeInsets.zero,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(12),
        border: selected
            ? Border.all(color: AppColors.blackish, width: 2)
            : null,
      ),
      child: Stack(
        children: [
          if (hasCheck)
            const Positioned(top: 0, left: 0, child: _CheckIndicator()),
          if (logoColor != null)
            Positioned(
              top: 0,
              right: 0,
              child: _LogoBox(color: logoColor!, text: logoText),
            ),
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w400,
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
                Text(
                  number,
                  style: const TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w500,
                    fontSize: 14,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CheckIndicator extends StatelessWidget {
  const _CheckIndicator();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 20,
      height: 20,
      decoration: const BoxDecoration(
        color: Colors.black,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Icon(Icons.check, color: Colors.white, size: 14),
      ),
    );
  }
}

class _LogoBox extends StatelessWidget {
  final Color color;
  final String? text;

  const _LogoBox({required this.color, this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 30,
      height: 20,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Center(
        child: text != null
            ? Text(
                text!,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 8,
                  fontFamily: 'SpaceGrotesk',
                ),
              )
            : null,
      ),
    );
  }
}

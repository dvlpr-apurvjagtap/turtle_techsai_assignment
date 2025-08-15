import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';
import 'package:turtle_techsai_assign/core/consts/app_images.dart';
import 'widgets/balance_card.dart';
import 'widgets/card_item_widget.dart';
import 'widgets/transaction_item_widget.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  final List<Map<String, String>> cards = const [
    {'title': 'Debit Card', 'number': '.... .... 4321', 'color': 'limeGreen'},
    {'title': 'Credit Card', 'number': '.... .... 2478', 'color': 'black'},
  ];

  final List<Map<String, dynamic>> transactions = const [
    {
      'image': AppImages.profile,
      'title': 'Starbucks Coffee',
      'date': 'October 17, 09:00 PM',
      'amount': '-\$44.80',
      'cashback': '+\$1.65',
    },
    {
      'image': AppImages.profile,
      'title': 'Amazon',
      'date': 'October 16, 02:45 PM',
      'amount': '-\$120.00',
      'cashback': '+\$3.00',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top bar
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'Good morning, Terry',
                      style: TextStyle(
                        fontFamily: 'SpaceGrotesk',
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                        color: AppColors.blackish,
                      ),
                    ),
                    Text(
                      'Welcome to Neobank',
                      style: TextStyle(
                        fontFamily: 'SpaceGrotesk',
                        fontWeight: FontWeight.w500,
                        fontSize: 16,
                        color: AppColors.grayText,
                      ),
                    ),
                  ],
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: AppColors.grayText, width: 1.5),
                  ),
                  child: Stack(
                    children: [
                      IconButton(
                        icon: const Icon(
                          Icons.notifications_outlined,
                          color: AppColors.blackish,
                        ),
                        onPressed: () {},
                      ),
                      const Positioned(
                        top: 10,
                        right: 13,
                        child: CircleAvatar(
                          radius: 5,
                          backgroundColor: AppColors.limeGreen,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Balance Card Widget
            const BalanceCard(),

            const SizedBox(height: 24),

            // Cards header
            Row(
              children: const [
                Text(
                  "Your cards",
                  style: TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: AppColors.blackish,
                  ),
                ),
                Spacer(),
                Text(
                  "+ New card",
                  style: TextStyle(
                    fontFamily: 'SpaceGrotesk',
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                    color: AppColors.blackish,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Cards list builder
            SizedBox(
              height: 180,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: cards.length,
                separatorBuilder: (_, __) => const SizedBox(width: 16),
                itemBuilder: (context, index) {
                  final card = cards[index];
                  return CardItemWidget(
                    title: card['title']!,
                    number: card['number']!,
                    colorKey: card['color']!,
                  );
                },
              ),
            ),

            const SizedBox(height: 24),

            // Transactions header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.white,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    children: const [
                      Text(
                        "Transactions",
                        style: TextStyle(
                          fontFamily: 'SpaceGrotesk',
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: AppColors.blackish,
                        ),
                      ),
                      Spacer(),
                      Text(
                        "See all",
                        style: TextStyle(
                          fontFamily: 'SpaceGrotesk',
                          fontWeight: FontWeight.w500,
                          fontSize: 16,
                          color: AppColors.blackish,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    height: 160,
                    child: ListView.separated(
                      itemCount: transactions.length,
                      separatorBuilder: (context, index) => const Divider(
                        indent: 50,
                        endIndent: 10,
                        thickness: 1,
                      ),
                      itemBuilder: (context, index) {
                        final transaction = transactions[index];
                        return TransactionItemWidget(
                          imageAsset: transaction['image'],
                          title: transaction['title'],
                          date: transaction['date'],
                          amount: transaction['amount'],
                          cashback: transaction['cashback'],
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

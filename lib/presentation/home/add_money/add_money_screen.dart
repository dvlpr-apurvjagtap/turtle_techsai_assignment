import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';
import 'package:turtle_techsai_assign/presentation/home/add_money/widgets/card_item_widget.dart';
import 'package:turtle_techsai_assign/presentation/home/add_money/widgets/payment_option_widget.dart';

class AddMoneyScreen extends StatelessWidget {
  const AddMoneyScreen({super.key});

  final List<Map<String, dynamic>> cards = const [
    {
      'color': AppColors.limeGreen,
      'selected': true,
      'title': 'Debit card',
      'number': '•••• 4568',
      'hasCheck': true,
      'logoColor': Colors.red,
      'logoText': null,
      'height': 130.0,
    },
    {
      'color': Colors.black87,
      'selected': false,
      'title': 'Credit card',
      'number': '•••• 2478',
      'hasCheck': false,
      'logoColor': Colors.white,
      'logoText': 'VISA',
      'height': 100.0,
    },
    {
      'color': Colors.grey,
      'selected': false,
      'title': 'Ban',
      'number': '••••',
      'hasCheck': false,
      'logoColor': null,
      'logoText': null,
      'height': 100.0,
      'isPartial': true,
    },
  ];

  final List<Map<String, dynamic>> paymentOptions = const [
    {
      'icon': Icons.account_balance_wallet_outlined,
      'title': 'Move your direct deposit',
    },
    {'icon': Icons.swap_horiz_outlined, 'title': 'Transfer from other banks'},
    {'icon': Icons.apple_outlined, 'title': 'Apple Pay'},
    {'icon': Icons.credit_card_outlined, 'title': 'Debit / Credit Card'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(context),
              const SizedBox(height: 32),
              const Text(
                'Select card',
                style: TextStyle(
                  fontFamily: 'SpaceGrotesk',
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: AppColors.blackish,
                ),
              ),
              const SizedBox(height: 16),

              // Cards row using ListView.builder inside SizedBox
              SizedBox(
                height: 140,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: cards.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 12),
                  itemBuilder: (context, index) {
                    final card = cards[index];
                    return CardItemWidget(
                      color: card['color'],
                      selected: card['selected'],
                      title: card['title'],
                      number: card['number'],
                      hasCheck: card['hasCheck'],
                      logoColor: card['logoColor'],
                      logoText: card['logoText'],
                      isPartial: card['isPartial'] ?? false,
                    );
                  },
                ),
              ),

              const SizedBox(height: 32),

              const Text(
                'Add money to Neobank',
                style: TextStyle(
                  fontFamily: 'SpaceGrotesk',
                  fontWeight: FontWeight.w600,
                  fontSize: 18,
                  color: AppColors.blackish,
                ),
              ),

              const SizedBox(height: 16),

              Column(
                children: paymentOptions
                    .map(
                      (option) => PaymentOptionWidget(
                        icon: option['icon'],
                        title: option['title'],
                        hasArrow: true,
                      ),
                    )
                    .toList(),
              ),

              const SizedBox(height: 100), // Space for bottom navigation
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            border: Border.all(width: 1, color: AppColors.grayText),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: Icon(
                Icons.arrow_back_ios,
                color: AppColors.blackish,
                size: 20,
              ),
              padding: EdgeInsets.zero,
            ),
          ),
        ),
        Expanded(
          child: Text(
            'Add money',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'SpaceGrotesk',
              fontWeight: FontWeight.w600,
              fontSize: 24,
              color: AppColors.blackish,
            ),
          ),
        ),
        const SizedBox(width: 40), // Balance the back button
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';
import 'package:turtle_techsai_assign/presentation/profile/widgets/info_row.dart';
import 'widgets/profile_header.dart';
import 'widgets/info_card.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: const [
            Text(
              "Profile",
              style: TextStyle(
                fontFamily: 'SpaceGrotesk',
                fontWeight: FontWeight.bold,
                fontSize: 24,
                color: AppColors.blackish,
              ),
            ),
            SizedBox(height: 16),
            ProfileHeader(),
            SizedBox(height: 24),
            InfoCard(
              title: "Personal info",
              editable: true,
              children: [
                InfoRow(
                  icon: Icons.person,
                  label: "Name",
                  value: "Terry Melton",
                ),
                InfoRow(
                  icon: Icons.email_outlined,
                  label: "E-mail",
                  value: "melton89@gmail.com",
                ),
                InfoRow(
                  icon: Icons.phone_outlined,
                  label: "Phone number",
                  value: "+1 201 555-0123",
                ),
                InfoRow(
                  icon: Icons.home_outlined,
                  label: "Home address",
                  value: "70 Rainey Street, Apartment 146, Austin TX 78701",
                ),
              ],
            ),
            SizedBox(height: 16),
            InfoCard(
              title: "Account info",
              children: [
                InfoRow(
                  icon: Icons.account_balance,
                  label: "Account Number",
                  value: "**** 1234",
                ),
                InfoRow(
                  icon: Icons.credit_card,
                  label: "Card Type",
                  value: "Debit Card",
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

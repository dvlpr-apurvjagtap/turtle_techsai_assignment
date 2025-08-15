import 'package:flutter/material.dart';
import 'package:turtle_techsai_assign/core/consts/app_colors.dart';
import 'package:turtle_techsai_assign/core/consts/app_images.dart';
import 'package:turtle_techsai_assign/presentation/home/home_screen.dart';
import 'package:turtle_techsai_assign/presentation/map/map_screen.dart';
import 'package:turtle_techsai_assign/presentation/profile/profile_screen.dart';
import 'package:turtle_techsai_assign/presentation/settings/setting_screen.dart';
import 'package:turtle_techsai_assign/presentation/transfer/transfer_screen.dart';

class BottomNavbar extends StatefulWidget {
  const BottomNavbar({super.key});

  @override
  State<BottomNavbar> createState() => _BottomNavbarState();
}

class _BottomNavbarState extends State<BottomNavbar> {
  int _currentIndex = 0;

  final List<Widget> _screens = [
    const HomeScreen(),
    const MapScreen(),
    const TransferScreen(),
    const SettingScreen(),
    const ProfileScreen(),
  ];

  List<BottomNavigationBarItem> _buildNavItems() {
    return [
      BottomNavigationBarItem(
        icon: Image.asset(AppImages.home, width: 20),
        label: "Home",
        activeIcon: Image.asset(AppImages.selectedhome, width: 20),
      ),
      BottomNavigationBarItem(
        icon: Image.asset(AppImages.map, width: 20),
        label: "Map",
        activeIcon: Image.asset(AppImages.selectedmap, width: 20),
      ),
      BottomNavigationBarItem(
        icon: Image.asset(AppImages.transfer, width: 20),
        label: "Transfer",
      ),
      BottomNavigationBarItem(
        icon: Image.asset(AppImages.settings, width: 20),
        label: "Settings",
        activeIcon: Image.asset(AppImages.selectedsettings, width: 20),
      ),
      BottomNavigationBarItem(
        icon: CircleAvatar(
          radius: 12,
          backgroundColor: AppColors.limeGreen,
          child: ClipRRect(
            borderRadius: BorderRadiusGeometry.circular(20),
            child: Image.asset(
              AppImages.profile,
              height: 20,
              width: 20,
              fit: BoxFit.cover,
            ),
          ),
        ),
        label: "Profile",
      ),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.lightGray,
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: _buildNavItems(),
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.blackish,
        unselectedItemColor: AppColors.blackish,
        backgroundColor: Colors.white,
        elevation: 8,
        selectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w500,
          fontSize: 12,
        ),
        unselectedLabelStyle: const TextStyle(
          fontWeight: FontWeight.w400,
          fontSize: 11,
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import '../../../../../../core/constants/colors.dart';
import '../../../../../../core/constants/strings.dart';

class MainTabBarSection extends StatelessWidget {
  const MainTabBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1B33),
          borderRadius: BorderRadius.circular(25),
        ),
        child: TabBar(
          indicator: BoxDecoration(
            color: AppColors.buttonColor,
            borderRadius: BorderRadius.circular(25),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w400,
          ),
          tabs: const [
            Tab(text: AppStrings.favorite),
            Tab(text: AppStrings.download),
            Tab(text: AppStrings.playlist),
          ],
        ),
      ),
    );
  }
}

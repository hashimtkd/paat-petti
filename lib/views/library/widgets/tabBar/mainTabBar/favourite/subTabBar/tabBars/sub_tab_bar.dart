import 'package:flutter/material.dart';
import '../../../../../../../../core/constants/colors.dart';
import '../../../../../../../../core/constants/strings.dart';

class SubTabBarSection extends StatelessWidget {
  const SubTabBarSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Container(
        height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF1C1B33),
          borderRadius: BorderRadius.circular(20),
        ),
        child: TabBar(
          indicator: BoxDecoration(
            color: AppColors.buttonColor,
            borderRadius: BorderRadius.circular(20),
          ),
          indicatorSize: TabBarIndicatorSize.tab,
          dividerColor: Colors.transparent,
          labelColor: Colors.white,
          unselectedLabelColor: Colors.grey,
          labelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
          unselectedLabelStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w400,
          ),
          tabs: const [
            Tab(text: AppStrings.music),
            Tab(text: AppStrings.album),
            Tab(text: AppStrings.artist),
          ],
        ),
      ),
    );
  }
}

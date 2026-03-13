import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';

import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/presentation/home/widgets/recentlyPlayedSection.dart';
import 'package:paat_petti/presentation/home/widgets/recommendedSection.dart';
import 'package:paat_petti/presentation/home/widgets/userProfileSection.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                UserProfileSection(),
                SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppStrings.homePageDilog,
                      style: TextStyle(
                        color: AppColors.secondaryTextColor,
                      ).bold.size(26),
                    ),
                  ],
                ),
                SizedBox(height: 40),
                RecentlyPlayedSection(),
                SizedBox(height: 30),
                RecommendedSection(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

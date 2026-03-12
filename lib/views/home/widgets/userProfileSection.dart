import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/image_paths.dart';
import 'package:paat_petti/core/utils/extenstions.dart';

class UserProfileSection extends StatelessWidget {
  const UserProfileSection({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundImage: AssetImage(AppImages.photo), radius: 20),
        SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Hashim",
              style: TextStyle(color: AppColors.secondaryTextColor).size(13),
            ),
            Text(
              "hashim@123.com",
              style: TextStyle(
                color: AppColors.secondaryTextColor.withOpacity(0.7),
              ).size(10),
            ),
          ],
        ),
      ],
    );
  }
}

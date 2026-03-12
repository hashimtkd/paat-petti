import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/image_paths.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';

class RecentlyPlayedSection extends StatelessWidget {
  const RecentlyPlayedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.recentlyPlayed,
              style: TextStyle(
                color: AppColors.secondaryTextColor,
              ).medium.size(18),
            ),
          ],
        ),
        SizedBox(height: 16),
        SizedBox(
          height: 100,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            shrinkWrap: true,
            itemCount: 20,
            itemBuilder: (context, index) {
              return _recentlyPlayedItems();
            },
            separatorBuilder: (context, index) => SizedBox(width: 5),
          ),
        ),
      ],
    );
  }

  Widget _recentlyPlayedItems() {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.photo),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(),
          ),
          child: Image.asset(AppImages.photo, width: 50, height: 50),
        ),
        SizedBox(height: 8),
        Text(
          "doom",
          style: TextStyle(color: AppColors.secondaryTextColor).size(12),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/image_paths.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';

class RecommendedSection extends StatelessWidget {
  const RecommendedSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppStrings.recommendForYou,
              style: TextStyle(
                color: AppColors.secondaryTextColor,
              ).medium.size(18),
            ),
          ],
        ),
        SizedBox(height: 10),
        SizedBox(
          child: ListView.separated(
            physics: NeverScrollableScrollPhysics(),
            scrollDirection: Axis.vertical,
            shrinkWrap: true,
            itemCount: 10,
            itemBuilder: (context, index) {
              return _buildRecommendedItems();
            },
            separatorBuilder: (context, index) => SizedBox(height: 5),
          ),
        ),
      ],
    );
  }

  Widget _buildRecommendedItems() {
    return Row(
      children: [
        Container(
          width: 70,
          height: 70,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.photo),
              fit: BoxFit.cover,
            ),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(),
          ),
        ),
        SizedBox(width: 16),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          spacing: 5,
          children: [
            Text(
              "Name of music",
              style: TextStyle(color: AppColors.textColor).size(14),
            ),
            Text(
              "Artist",
              style: TextStyle(color: AppColors.secondaryTextColor).size(12),
            ),
            Text(
              "4k views",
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

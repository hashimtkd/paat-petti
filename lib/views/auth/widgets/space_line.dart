import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';

class SpaceLine extends StatelessWidget {
  const SpaceLine({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 290,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Container(color: AppColors.primary, width: 120, height: 1),
          Text(
            AppStrings.or,
            style: TextStyle(color: AppColors.secondaryTextColor).bold.size(14),
          ),
          Container(color: AppColors.primary, width: 120, height: 1),
        ],
      ),
    );
  }
}

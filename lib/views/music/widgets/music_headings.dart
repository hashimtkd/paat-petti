import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/utils/extenstions.dart';

class MusicHeadings extends StatelessWidget {
  final String heading;
  final String artist;
  const MusicHeadings({super.key, required this.heading, required this.artist});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      spacing: 5,
      children: [
        Text(heading, style: TextStyle(color: AppColors.textColor).size(24)),
        Text(
          artist,
          style: TextStyle(color: AppColors.secondaryTextColor).size(18),
        ),
      ],
    );
  }
}

import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';

class MusicControlButtons extends StatelessWidget {
  const MusicControlButtons({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        Icon(Icons.shuffle, color: AppColors.textColor, size: 28),
        Icon(Icons.skip_previous, color: AppColors.textColor, size: 35),
        CircleAvatar(
          radius: 35,
          backgroundColor: AppColors.primary,
          child: Icon(Icons.pause, color: AppColors.textColor, size: 35),
        ),
        Icon(Icons.skip_next, color: AppColors.textColor, size: 35),
        Icon(Icons.repeat, color: AppColors.textColor, size: 28),
      ],
    );
  }
}

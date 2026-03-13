import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';

class MusicProgressBar extends StatelessWidget {
  const MusicProgressBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Slider(
          value: 40,
          min: 0,
          max: 100,
          onChanged: (value) {},
          activeColor: AppColors.primary,
          inactiveColor: AppColors.textColor,
        ),

        Padding(
          padding: const EdgeInsets.only(left: 20, right: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text("1:25", style: TextStyle(color: Colors.white70)),
              Text("3:15", style: TextStyle(color: Colors.white70)),
            ],
          ),
        ),
      ],
    );
  }
}

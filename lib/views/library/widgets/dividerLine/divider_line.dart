import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';

class DividerLine extends StatelessWidget {
  const DividerLine({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(width: 338, height: 0.5, color: AppColors.primary);
  }
}

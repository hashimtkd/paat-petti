import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/utils/validators.dart';

class AppTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final Widget? suffixIcon;
  const AppTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.suffixIcon,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310,
      height: 49,
      decoration: BoxDecoration(
        color: AppColors.textFeildColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(left: 8, right: 8),
          child: TextFormField(
            style: TextStyle(color: AppColors.textColor),
            controller: widget.controller,
            decoration: InputDecoration(
              hintText: widget.hintText,
              hintStyle: TextStyle(color: AppColors.textColor),
              border: InputBorder.none,
              suffix: widget.suffixIcon,
            ),
            validator: Validators.emailValidation,
          ),
        ),
      ),
    );
  }
}

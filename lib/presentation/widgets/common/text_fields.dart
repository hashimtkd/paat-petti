import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';

class AppTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final String? Function(String?)? validator;
  final Widget? suffixIcon;
  final IconData? prefixIcon;
  final bool isPasswordField;
  const AppTextField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isPasswordField = false,
    this.suffixIcon,
    this.validator,
    this.prefixIcon,
  });

  @override
  State<AppTextField> createState() => _AppTextFieldState();
}

class _AppTextFieldState extends State<AppTextField> {
  bool _obscureText = true;

  void _togglePasswordVisibility() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 310,

      decoration: BoxDecoration(
        color: AppColors.textFeildColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Padding(
        padding: const EdgeInsets.only(left: 8, right: 8, top: 5),
        child: TextFormField(
          style: TextStyle(color: AppColors.textColor),
          controller: widget.controller,
          decoration: InputDecoration(
            hintText: widget.hintText,
            hintStyle: TextStyle(color: AppColors.textColor),
            border: InputBorder.none,
            prefixIcon: widget.prefixIcon != null
                ? Icon(widget.prefixIcon)
                : null,
            suffixIcon: widget.isPasswordField
                ? IconButton(
                    icon: Icon(
                      _obscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                    onPressed: _togglePasswordVisibility,
                  )
                : widget.suffixIcon,
          ),
          obscureText: widget.isPasswordField ? _obscureText : false,

          validator: widget.validator,
        ),
      ),
    );
  }
}

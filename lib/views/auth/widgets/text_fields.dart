import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/utils/validators.dart';

class PasswordTextField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  const PasswordTextField({
    super.key,
    required this.hintText,
    required this.controller,
  });

  @override
  State<PasswordTextField> createState() => _PasswordTextFieldState();
}

class _PasswordTextFieldState extends State<PasswordTextField> {
  final _formKey = GlobalKey<FormState>();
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
      height: 49,
      decoration: BoxDecoration(
        color: AppColors.textFeildColor,
        borderRadius: BorderRadius.all(Radius.circular(20)),
      ),
      child: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.only(left: 20),
          child: TextFormField(
            style: TextStyle(color: AppColors.secondaryTextColor),
            controller: widget.controller,
            decoration: InputDecoration(
              border: InputBorder.none,
              hintText: widget.hintText,
              suffixIcon: IconButton(
                icon: Icon(
                  _obscureText ? Icons.visibility : Icons.visibility_off,
                ),
                onPressed: _togglePasswordVisibility,
              ),
            ),
            obscureText: _obscureText,

            validator: Validators.passwordvalidation,
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/image_paths.dart';

import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_bloc.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_event.dart';

class AuthTextFieldButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const AuthTextFieldButton({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.all(Radius.circular(20)),
      child: Container(
        width: 310,
        height: 49,
        decoration: BoxDecoration(
          color: AppColors.buttonColor,
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
        child: Center(
          child: Text(
            text,
            style: TextStyle(color: AppColors.textColor).bold.size(16),
          ),
        ),
      ),
    );
  }
}

class AuthTextButton extends StatelessWidget {
  final String text;
  final VoidCallback? onTap;
  const AuthTextButton({super.key, required this.text, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Text(
        text,
        style: TextStyle(color: AppColors.buttonColor).bold.size(14),
      ),
    );
  }
}

class GoogleSignInButton extends StatelessWidget {
  const GoogleSignInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        context.read<AuthBloc>().add(SignInWithGoogleEvent());
      },
      child: Image.asset(
        AppImages.google,
        height: 20,
        width: 20,
        fit: BoxFit.contain,
      ),
    );
  }
}

class PhoneNumberSignInButton extends StatelessWidget {
  const PhoneNumberSignInButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(Icons.phone, color: AppColors.buttonColor, size: 22);
  }
}

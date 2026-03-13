import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paat_petti/core/constants/app_routes.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/presentation/auth/widgets/buttons.dart';
import 'package:paat_petti/presentation/auth/widgets/space_line.dart';

import 'package:paat_petti/presentation/widgets/common/text_fields.dart';

class SignupScreen extends StatelessWidget {
  SignupScreen({super.key});

  final TextEditingController emailPhoneController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              IconButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back, color: AppColors.textColor),
              ),
              SizedBox(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(right: 155, top: 20),
                      child: Text(
                        AppStrings.signUpWelcome,
                        style: GoogleFonts.abhayaLibre(
                          textStyle: TextStyle(
                            color: AppColors.secondaryTextColor,
                          ).bold.size(32),
                        ),
                      ),
                    ),
                    Text(
                      AppStrings.signUpSubtitle,
                      style: GoogleFonts.actor(
                        textStyle: TextStyle(
                          color: AppColors.secondaryTextColor,
                        ).bold.size(18),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    child: Column(
                      spacing: 10,
                      children: [
                        Text(
                          AppStrings.signUp,
                          style: TextStyle(
                            color: AppColors.textColor,
                          ).bold.size(24),
                        ),
                        AppTextField(
                          hintText: AppStrings.emailOrPhone,
                          controller: emailPhoneController,
                        ),
                        AppTextField(
                          hintText: AppStrings.password,
                          controller: passwordController,
                        ),
                        AuthTextFieldButton(
                          text: AppStrings.signUp,
                          onTap: () {
                            Navigator.pushReplacementNamed(
                              context,
                              AppRoutes.bottomNav,
                            );
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              AuthTextButton(
                text: "Already have an account? Sign In",
                onTap: () {
                  Navigator.pop(context);
                },
              ),
              const SizedBox(height: 50),
              SpaceLine(),
              const SizedBox(height: 30),
              Text(
                AppStrings.signUpWith,
                style: TextStyle(
                  color: AppColors.secondaryTextColor,
                ).medium.size(14),
              ),
              const SizedBox(height: 20),
              const Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GoogleSignInButton(),
                  SizedBox(width: 30),
                  PhoneNumberSignInButton(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

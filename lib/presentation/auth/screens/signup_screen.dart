import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:paat_petti/core/constants/app_routes.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/core/utils/validators.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_bloc.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_event.dart';
import 'package:paat_petti/presentation/auth/bolc/auth_state.dart';
import 'package:paat_petti/presentation/auth/widgets/buttons.dart';
import 'package:paat_petti/presentation/auth/widgets/space_line.dart';

import 'package:paat_petti/presentation/widgets/common/text_fields.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final TextEditingController emailPhoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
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
                child: Padding(
                  padding: const EdgeInsets.only(left: 10),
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
              ),

              const SizedBox(height: 100),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    child: Form(
                      key: _formKey,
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
                            prefixIcon: Icons.email,

                            hintText: AppStrings.emailOrPhone,
                            controller: emailPhoneController,
                            validator: Validators.emailValidation,
                          ),
                          AppTextField(
                            prefixIcon: Icons.lock,
                            isPasswordField: true,
                            hintText: AppStrings.password,
                            controller: passwordController,
                            validator: Validators.passwordvalidation,
                          ),
                          BlocConsumer<AuthBloc, AuthState>(
                            listener: (context, state) {
                              if (state is AuthStateSuccess) {
                                Navigator.pushReplacementNamed(
                                  context,
                                  AppRoutes.bottomNav,
                                );
                              }

                              if (state is AuthStateError) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text(state.error)),
                                );
                              }
                            },

                            builder: (context, state) {
                              return AuthTextFieldButton(
                                text: AppStrings.signUp,
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<AuthBloc>().add(
                                      SignUpEvent(
                                        email: emailPhoneController.text,
                                        password: passwordController.text,
                                      ),
                                    );
                                  }
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  AuthTextButton(
                    text: "Already have an account? Sign In",
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
              const SizedBox(height: 50),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [SpaceLine()],
              ),
              const SizedBox(height: 30),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    AppStrings.signUpWith,
                    style: TextStyle(
                      color: AppColors.secondaryTextColor,
                    ).medium.size(14),
                  ),
                ],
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

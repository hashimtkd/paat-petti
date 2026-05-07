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

class SigninScreen extends StatefulWidget {
  const SigninScreen({super.key});

  @override
  State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
  final TextEditingController emailPhoneController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, top: 20),
                child: SizedBox(
                  child: Row(
                    children: [
                      Column(
                        children: [
                          Text(
                            AppStrings.signInWelcome,
                            style: GoogleFonts.abhayaLibre(
                              textStyle: TextStyle(
                                color: AppColors.secondaryTextColor,
                              ).bold.size(32),
                            ),
                          ),
                          Text(
                            AppStrings.signInSubtitle,
                            style: GoogleFonts.actor(
                              textStyle: TextStyle(
                                color: AppColors.secondaryTextColor,
                              ).bold.size(18),
                            ),
                          ),
                        ],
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
                            AppStrings.signIn,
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
                                text: AppStrings.signIn,
                                onTap: () {
                                  if (_formKey.currentState!.validate()) {
                                    context.read<AuthBloc>().add(
                                      SignInEvent(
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
              Padding(
                padding: const EdgeInsets.only(left: 25, right: 25),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    AuthTextButton(
                      text: AppStrings.createAccount,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.signup);
                      },
                    ),
                    AuthTextButton(
                      text: AppStrings.forgotPassword,
                      onTap: () {
                        Navigator.pushNamed(context, AppRoutes.forgotPassword);
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),
              SpaceLine(),
              const SizedBox(height: 30),
              Text(
                AppStrings.signInWith,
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

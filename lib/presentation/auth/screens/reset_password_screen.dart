import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/app_routes.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/core/utils/extenstions.dart';
import 'package:paat_petti/views/auth/widgets/buttons.dart';
import 'package:paat_petti/widgets/common/text_fields.dart';

class ResetPasswordScreen extends StatelessWidget {
  ResetPasswordScreen({super.key});
  final TextEditingController textController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.textColor),
        ),
        centerTitle: true,
        title: Text(
          AppStrings.resetPassword,
          style: TextStyle(color: AppColors.textColor).bold.size(24),
        ),
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.only(top: 20),
          child: Column(
            spacing: 20,
            children: [
              AppTextField(
                hintText: AppStrings.emailOrPhone,
                controller: textController,
              ),
              AuthTextFieldButton(
                text: AppStrings.sendLink,
                onTap: () {
                 
                  Navigator.pop(context);
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

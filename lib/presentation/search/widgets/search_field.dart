import 'package:flutter/material.dart';
import 'package:paat_petti/core/constants/colors.dart';
import 'package:paat_petti/core/constants/strings.dart';
import 'package:paat_petti/presentation/widgets/common/text_fields.dart';

class SearchField extends StatefulWidget {
  const SearchField({super.key});

  @override
  State<SearchField> createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  TextEditingController searchController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return AppTextField(
      hintText: AppStrings.whatDoYouWantToListenTo,
      controller: searchController,
      suffixIcon: Icon(Icons.search, color: AppColors.secondaryTextColor),
    );
  }
}

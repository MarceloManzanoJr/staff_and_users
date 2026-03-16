import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/text_string.dart';
import 'package:innolab_app/utils/helpers/helper_functions.dart';

class ADivider extends StatelessWidget {
  const ADivider({
    super.key,
    required this.diverderText,
  });

  final String diverderText;

  @override
  Widget build(BuildContext context) {
    final dark = AHelperFunctions.isDarkMode(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Flexible(child: Divider(color: dark? AColors.dark: AColors.grey, thickness: 0.5, indent: 60, endIndent: 5)),
        // Text(ATexts.orSignInWith.capitalize!, style: Theme.of(context).textTheme.labelMedium),
        Flexible(child: Divider(color: dark? AColors.dark: AColors.grey, thickness: 0.5, indent: 5, endIndent: 60))
      ]
    );
  }
}
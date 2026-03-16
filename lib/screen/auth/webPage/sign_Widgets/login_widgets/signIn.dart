import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/signTerms.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/size.dart';
import 'package:innolab_app/utils/constant/text_string.dart';

class ASignInForm extends StatelessWidget {
  const ASignInForm({
    super.key,
    required this.onBack,
  });

  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey("signin"),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [

        Align(
          alignment: Alignment.topLeft,
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: SizedBox(
              width: 32,
              height: 32,
              child: IconButton(
                onPressed: onBack,
                icon: const Icon(Iconsax.arrow_left_2),
                color: AColors.black,
                style: IconButton.styleFrom(
                  padding: const EdgeInsets.all(0),
                ),
              ),
            ),
          ),
        ),

        const SizedBox(height: 10),

        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.user),
            labelText: ATexts.username,
          ),
        ),

        const SizedBox(height: ASizes.spaceBtwInputFields),
        
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.password_check),
            labelText: ATexts.password,
            suffixIcon: Icon(Iconsax.eye_slash),
          ),
        ),

        const SizedBox(height: ASizes.spaceBtwInputFields),

        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: (){}, 
            child: const Text(ATexts.forgotPassword),
            ),
        ),
        
        const ATermsAgreement(),

        const SizedBox(height: 24),

        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: const EdgeInsets.only(right: 30.0),
            child: SizedBox(
              width: 120,
              height: 40,
              child: ElevatedButton(
                onPressed: () {
                  print("Login pressed");
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AColors.accent,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
                child: Text(
                  ATexts.signIn1, 
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: AColors.white),
                  
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

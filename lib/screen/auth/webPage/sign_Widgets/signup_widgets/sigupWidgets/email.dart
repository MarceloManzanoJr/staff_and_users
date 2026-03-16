import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/signTerms.dart';
import 'package:innolab_app/utils/constant/text_string.dart';



class SignUpEmailStep extends StatelessWidget {
  const SignUpEmailStep({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey("signup_email"),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        /// EMAIL / USERNAME
        TextFormField(
          decoration: const InputDecoration(
            prefixIcon: Icon(Iconsax.user),
            labelText: ATexts.username,
            labelStyle: const TextStyle(color: Colors.grey),
          ),
        ),

        const SizedBox(height: 14),
        const ATermsAgreement(),
      ],
    );
  }
}




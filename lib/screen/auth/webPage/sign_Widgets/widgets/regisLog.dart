import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/text_string.dart';

class ASignRegisLog extends StatelessWidget {
  const ASignRegisLog({super.key, 
  required this.onRegisterTap, 
  required this.accountStat,
  required this.accountStart
  });

  final VoidCallback onRegisterTap;
  final String accountStat;
  final String accountStart;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 30.0, top: 8.0),
      child: Align(
        alignment: Alignment.bottomRight,
        child: RichText(
          text: TextSpan(
            text: accountStat,
            style: Theme.of(context).textTheme.labelMedium,

            children: [
              TextSpan(
                text: accountStart,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AColors.accent,
                  fontWeight: FontWeight.w600,
                ),
                recognizer: TapGestureRecognizer()
                ..onTap = onRegisterTap,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

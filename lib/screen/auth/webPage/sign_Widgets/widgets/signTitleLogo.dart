import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/text_string.dart';

class ASignTitleLogo extends StatelessWidget {
  const ASignTitleLogo({super.key, required this.subtitle});

  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 2,
      child: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 40),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Image.asset(AImages.darkApplogo, height: 80),

              const SizedBox(height: 12),

              Text(
                ATexts.appSubTitle,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelMedium,
              ),

              const SizedBox(height: 24),

              Text(
                subtitle,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

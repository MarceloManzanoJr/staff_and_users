import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/text_string.dart';



class ATermsAgreement extends StatefulWidget {
  const ATermsAgreement({super.key});

  @override
  State<ATermsAgreement> createState() => _ATermsAgreementState();
}

class _ATermsAgreementState extends State<ATermsAgreement> {
  bool agree1 = false;
  bool agree2 = false;

  void _openLink(String url) {
    print("Opening $url");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [

      const SizedBox(height: 16),

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.scale(
              scale: 0.5,
              child: Checkbox(
                value: agree1,
                onChanged: (value) => setState(() => agree1 = value!),
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),

            Expanded(
              child: RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(height: 0.5),
                  children: [
                    const TextSpan(text: ATexts.agree),
                    TextSpan(
                      text: ATexts.terms,
                      style: const TextStyle(
                        color: Colors.blue,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _openLink("#"),
                    ),
                    const TextSpan(text: "."),
                  ],
                ),
              ),
            ),
          ],
        ),

          // const SizedBox(height: 1),
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Transform.scale(
              scale: 0.5,
              child: Checkbox(
                value: agree2,
                onChanged: (value) => setState(() => agree2 = value!),
                visualDensity: const VisualDensity(horizontal: -4, vertical: -4),
                materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              ),
            ),
            Expanded(
              child: RichText(
                text: TextSpan(
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(height: 0.5),
                  children: [

                    const TextSpan(text: ATexts.agree1),
                    
                    TextSpan(
                      text: ATexts.service,
                      style: const TextStyle(
                        color: Colors.blue,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _openLink("#"),
                    ),


                    const TextSpan(text: "  and  "),

                    TextSpan(
                      text: ATexts.policy,
                      style: const TextStyle(
                        color: Colors.blue,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () => _openLink("#"),
                    ),
                    const TextSpan(text: "."),
               
                  ],
                ),
              ),
            ),
          ],
        ),

        
      ],
    );
  }
}
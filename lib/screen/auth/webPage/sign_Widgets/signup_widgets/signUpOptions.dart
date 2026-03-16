import 'dart:io';
import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:image_picker/image_picker.dart';
import 'package:innolab_app/screen/auth/webPage/aSignInWeb.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/signup_widgets/sigupWidgets/accountSetup.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/signup_widgets/sigupWidgets/email.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/signup_widgets/sigupWidgets/password.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/regisLog.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/signTerms.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/text_string.dart';

class ASignUpOptions extends StatefulWidget {
  const ASignUpOptions({
    super.key,
    required this.currentStep,
    required this.onNext,
    required this.onPrev,
  });

  final int currentStep;
  final VoidCallback onNext;
  final VoidCallback onPrev;

  @override
  State<ASignUpOptions> createState() => _ASignUpOptions();
}

class _ASignUpOptions extends State<ASignUpOptions> {
  String getBtnText() {
    switch (widget.currentStep) {
      case 0:
        return ATexts.next;
      case 1:
        return ATexts.complete;
      case 2:
        return ATexts.enter;
      default:
        return ATexts.next;
    }
  }

  Widget getStepContent() {
    switch (widget.currentStep) {
      case 0:
        return const SignUpEmailStep();
      case 1:
        return const SignUpPasswordStep();

      default:
        return const AccountSetupStep();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: 3,
      child: Container(
        decoration: const BoxDecoration(
          border: Border(
            left: BorderSide(width: 1, color: AColors.borderPrimary),
          ),
        ),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 460),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  if (widget.currentStep > 0)
                    Align(
                      alignment: Alignment.centerLeft,
                      child: IconButton(
                        onPressed: widget.onPrev,
                        icon: const Icon(Iconsax.arrow_left_2),
                      ),
                    ),

                  const SizedBox(height: 20),

                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 500),
                    child: getStepContent(),
                  ),

                  const SizedBox(height: 24),

                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: const EdgeInsets.only(right: 30.0),
                      child: SizedBox(
                        width: 140,
                        height: 40,
                        child: ElevatedButton(
                          onPressed: widget.onNext,
                          child: Text(
                            getBtnText(),
                            style: Theme.of(context).textTheme.titleLarge?.copyWith(color: AColors.white, letterSpacing: 1.5),
                            ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 28),
                    if(widget.currentStep == 0)
                      ASignRegisLog(
                        onRegisterTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => const ASignInWeb()),
                          );
                        }, accountStat: ATexts.alreadyHaveAccount, 
                          accountStart: ATexts.signIn1,
                      ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}




import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/signTitleLogo.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/signup_widgets/signUpOptions.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/text_string.dart';

class ASignUpWeb extends StatefulWidget {
  const ASignUpWeb({super.key});

  @override
  State<ASignUpWeb> createState() => _ASignWebUpState();
}

class _ASignWebUpState extends State<ASignUpWeb> {
  int currentStep = 0;

  void nextStep() {
    setState(() {
      currentStep++;
    });
  }

  void prevStep() {
    setState(() {
      if (currentStep > 0) currentStep--;
    });
  }

  String getSubtitle() {
    switch (currentStep) {
      case 0:
        return ATexts.createTitle;
      case 1:
        return "Secure your account";
      case 2:
        return ATexts.registerComplete;
      default:
        return ATexts.createTitle;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SizedBox(
              width: 800,
              height: 380,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: SvgPicture.asset(
                      AImages.lightCard,
                      fit: BoxFit.fill,
                    ),
                  ),

                  Column(
                    children: [
                      Expanded(
                        flex: 4,
                        child: Row(
                          children: [

                            ASignTitleLogo(subtitle: getSubtitle()),

                            ASignUpOptions(currentStep: currentStep, onNext: nextStep, onPrev: prevStep,
                            
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

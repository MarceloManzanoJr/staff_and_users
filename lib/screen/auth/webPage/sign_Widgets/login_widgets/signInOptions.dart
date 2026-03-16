import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:innolab_app/screen/auth/webPage/aSignUpWeb.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/regisLog.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/login_widgets/signIn.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/login_widgets/signLoginBtn.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/signTerms.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/signup_widgets/signUp.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/text_string.dart';

enum AuthMode { signHome, signIn, signUp }

class ASignInOptions extends StatefulWidget {
  const ASignInOptions({super.key});
  @override
  State<ASignInOptions> createState() => _ASignInOptions();
}

class _ASignInOptions extends State<ASignInOptions> {
  AuthMode mode = AuthMode.signHome;
  bool isForward = true;

  void goHome() {
    setState(() {
      isForward = false;
      mode = AuthMode.signHome;
    });
  }

  void goSignIn() {
    setState(() {
      isForward = true;
      mode = AuthMode.signIn;
    });
  }

  void goSignUp() {
    setState(() {
      isForward = true;
      mode = AuthMode.signUp;
    });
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

              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,

                transitionBuilder: (child, animation) {
                  final offsetAnimation = Tween<Offset>(
                    begin: isForward ? const Offset(1, 0) : const Offset(-1, 0),
                    end: Offset.zero,
                  ).animate(animation);

                  final opacityAnimation = animation.drive(
                    Tween<double>(begin: 0, end: 1),
                  );

                  return FadeTransition(
                    opacity: opacityAnimation,
                    child: SlideTransition(
                      position: offsetAnimation,
                      child: child,
                    ),
                  );
                },

                child: _buildContent(),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildContent() {
    switch (mode) {
      case AuthMode.signHome:
        return ASignHome(onEmailTap: goSignIn, onRegisterTap: goSignUp);

      case AuthMode.signIn:
        return ASignInForm(onBack: goHome);

      case AuthMode.signUp:
        return ASignUpForm(onBack: goHome);
    }
  }
}

class ASignHome extends StatelessWidget {
  const ASignHome({
    super.key,
    required this.onEmailTap,
    required this.onRegisterTap,
  });

  final VoidCallback onEmailTap;
  final VoidCallback onRegisterTap;

  @override
  Widget build(BuildContext context) {
    return Column(
      key: const ValueKey("home"),
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ALoginButton(
          text: ATexts.username,
          iconBgColor: AColors.accent,
          icon: const Icon(Iconsax.sms, color: AColors.white, size: 20),
          onTap: onEmailTap,
        ),

        ALoginButton(
          text: ATexts.google,
          icon: Image.asset(AImages.googleLogo, width: 38, height: 38),
          onTap: () {},
        ),

        ALoginButton(
          text: ATexts.facebook,
          icon: Image.asset(AImages.facebookLogo, width: 38, height: 38),
          onTap: () {},
        ),

        const ATermsAgreement(),
        const SizedBox(height: 12),

        ASignRegisLog(
          onRegisterTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const ASignUpWeb()),
            );
          }, accountStat: ATexts.dontHaveAccount, 
            accountStart: ATexts.registerNow,
        ),
      ],
    );
  }
}

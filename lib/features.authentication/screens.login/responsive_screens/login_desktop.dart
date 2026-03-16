import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/login_widgets/signInOptions.dart';
import 'package:innolab_app/screen/auth/webPage/sign_Widgets/widgets/signTitleLogo.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/text_string.dart';
import 'package:innolab_app/utils/device/device_utility.dart';


class LoginDesktopTablet extends StatefulWidget {
  const LoginDesktopTablet({super.key});

  @override
  State<LoginDesktopTablet> createState() => _LoginDesktopTabletState();
}

class _LoginDesktopTabletState extends State<LoginDesktopTablet> {

  @override
  Widget build(BuildContext context) {

    final isMobile = ADeviceUtility.isMobile(context);

    return Scaffold(
      body: Center(
        child: SizedBox(
          width: isMobile ? double.infinity : 800,
          height: isMobile ? null : 380,
          child: Stack(
            children: [

              if(!isMobile)
                Positioned.fill(
                child: SvgPicture.asset(
                  AImages.lightCard,
                  fit: BoxFit.fill,
                ),
              ),

              /// 🔹 Responsive Layout
              Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                children:  [
                  
                  isMobile
                    ? const ASignTitleLogo(subtitle: ATexts.signIn)
                    : const Expanded(child: ASignTitleLogo(subtitle: ATexts.signIn)),
                  
                  isMobile
                    ? const ASignInOptions()
                    : const Expanded(child: ASignInOptions()),
                ],
              ),

            ],
          ),
        ),
      ),
    );
  }
}
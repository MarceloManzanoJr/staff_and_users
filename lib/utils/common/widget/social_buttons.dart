import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/size.dart';


class ASocialButton extends StatelessWidget {
  const ASocialButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            decoration: BoxDecoration(border: Border.all(color: AColors.grey), borderRadius: BorderRadius.circular(100)),
            child: IconButton(
              onPressed: (){},
              icon: const Image(
                width: ASizes.iconMedium,
                height: ASizes.iconMedium,
                image: AssetImage(AImages.googleLogo),
              ) 
              ),
          ),
          const SizedBox(width: ASizes.spaceBtwItems),
          Container(
            decoration: BoxDecoration(border: Border.all(color: AColors.grey), borderRadius: BorderRadius.circular(100)),
            child: IconButton(
              onPressed: (){},
              icon: const Image(
                width: ASizes.iconMedium,
                height: ASizes.iconMedium,
                image: AssetImage(AImages.facebookLogo),
              ) 
              ),
          ),
      ],
    );
  }
}
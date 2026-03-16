import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:innolab_app/common/widgets/images/a_rounded_img.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/enums.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/size.dart';
import 'package:innolab_app/utils/device/device_utility.dart';

class AHeader extends StatelessWidget implements PreferredSizeWidget {
  const AHeader({super.key,  this.scaffoldKey});

  final GlobalKey<ScaffoldState>? scaffoldKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AColors.white,
        border: Border(bottom: BorderSide(color: AColors.grey, width: 1)),
      ),
      padding: const EdgeInsets.symmetric(
        horizontal: ASizes.md,
        vertical: ASizes.sm,
      ),
      child: AppBar(

        // Mobile Menu
        leading: !ADeviceUtility.isDesktopScreen(context)
            ? IconButton(onPressed: () => scaffoldKey?.currentState?.openDrawer(), icon: const Icon(Iconsax.menu_1))
            : null,

        // Search field
        title: ADeviceUtility.isDesktopScreen(context)
            ? SizedBox(
                width: 400,
                child: TextFormField(
                  decoration: const InputDecoration(
                    prefixIcon: Icon(Iconsax.search_normal),
                    hintText: 'Search something...',
                  ),
                ),
              )
            : null,

        // Actions
        actions: [
          if (!ADeviceUtility.isDesktopScreen(context))
            IconButton(
              icon: const Icon(Iconsax.search_normal),
              onPressed: () {},
            ),
          IconButton(icon: const Icon(Iconsax.notification), onPressed: () {}),
          const SizedBox(width: ASizes.spaceBtwItems),

          // User Data
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
                ARoundedImage(
                width: 40,
                height: 40,
                padding: 2,
                imageType: ImageType.asset,
                image: AImages.user,
                ),


                SizedBox(width:  ASizes.sm),

                if(!ADeviceUtility.isMobileScreen(context))
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Wellcome back', style: Theme.of(context).textTheme.titleLarge),
                      Text('Mavuika', style: Theme.of(context).textTheme.labelMedium),
                    ],
                  ),

            ],

          ),

          
          
        ],
      ),
    );
  }

  @override
  // TODO: implement preferredSize
  Size get preferredSize =>
      Size.fromHeight(ADeviceUtility.getAppBarHeight() + 15);
}

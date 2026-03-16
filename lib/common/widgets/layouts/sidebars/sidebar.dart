import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:innolab_app/common/widgets/layouts/sidebars/menu/menu_item.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/image_string.dart';
import 'package:innolab_app/utils/constant/size.dart';
import 'package:innolab_app/utils/constant/text_string.dart';
import 'package:innolab_app/utils/routes/routes.dart';

class ASideBar extends StatelessWidget {
  const ASideBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      shape: BeveledRectangleBorder(),
      child: Container(
        decoration: const BoxDecoration(
          color: AColors.white,
          border: Border(right: BorderSide(color: AColors.grey, width: 1))
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [

              Image.asset(width: 130, height: 130, AImages.darkApplogo),
              const SizedBox(height: ASizes.spaceBtwItemsSmall),

              Padding(
                padding: EdgeInsets.all(ASizes.md),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          ATexts.menu,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .apply(letterSpacingDelta: 1.2),
                        ),
                      ],
                    ),
  
                    // Menu Items
                    const SizedBox(height: ASizes.spaceBtwItems),
                    const AMenuItem(route: ARoutes.home, icon: Iconsax.home, itemName: ATexts.home),
                    const AMenuItem(route: ARoutes.quote, icon: Iconsax.note_text, itemName: ATexts.quote),
                    const AMenuItem(route: ARoutes.request, icon: Iconsax.document_upload, itemName: ATexts.request),
                    const AMenuItem(route: ARoutes.message, icon: Iconsax.message, itemName: ATexts.message),
                    const AMenuItem(route: ARoutes.sched, icon: Iconsax.calendar, itemName: ATexts.sched),


                    
                    // Second Part menu
                    const SizedBox(height: ASizes.spaceBtwSections),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          ATexts.setting,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall!
                              .apply(letterSpacingDelta: 1.2),
                        ),
                      ],
                    ),
                    const SizedBox(height: ASizes.spaceBtwItems),
                    const AMenuItem(route: ARoutes.setting, icon: Iconsax.setting2, itemName: ATexts.setting),
                    const AMenuItem(route: ARoutes.logout, icon: Iconsax.logout, itemName: ATexts.logout),


                  ],
                ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}



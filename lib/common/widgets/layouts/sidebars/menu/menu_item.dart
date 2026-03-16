import 'package:flutter/material.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_instance/src/extension_instance.dart';
import 'package:get/state_manager.dart';
import 'package:innolab_app/common/widgets/layouts/sidebars/sidebar_controller.dart';
import 'package:innolab_app/utils/constant/colors.dart';
import 'package:innolab_app/utils/constant/size.dart';


class AMenuItem extends StatelessWidget {
  const AMenuItem({
    super.key,
    required this.route,
    required this.icon,
    required this.itemName,
  });

  final String route;
  final IconData icon;
  final String itemName;

  @override
  Widget build(BuildContext context) {
    final menuController = Get.put(SideBarController());

    return InkWell(
      onTap: () => menuController.menuOnTap(route),
      onHover: (hovering) => hovering ? menuController.changeHoverItem(route) : menuController.changeHoverItem(''),
      child: Obx(
        () => Padding(
          padding: const EdgeInsets.symmetric(vertical: ASizes.xs),
          child: Container(
            height: 40,
            decoration: BoxDecoration(
              color: menuController.isHovering(route) || menuController.isActive(route) ? AColors.primaryColor : Colors.transparent,
              borderRadius: BorderRadius.circular(ASizes.cardRadiusMd),
            ),
        
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    left: ASizes.lg,
                    top: ASizes.sm,
                    bottom: ASizes.sm,
                    right: ASizes.lg,
                  ),

                  child: menuController.isActive(route) 
                    ? Icon(icon, color: AColors.white) 
                    : Icon(icon, size: 22, color: menuController.isHovering(route) ? AColors.white : AColors.grey),
                ),
        

                if(menuController.isHovering(route) || menuController.isActive(route))
                  Flexible(child: Text(itemName,style: Theme.of(context,).textTheme.bodyMedium!.apply(color: AColors.white)))
                else
                  Flexible(child: Text(itemName,style: Theme.of(context,).textTheme.bodyMedium!.apply(color: AColors.darkGrey))),

              ],
            ),
          ),
        ),
      ),
    );
  }
}

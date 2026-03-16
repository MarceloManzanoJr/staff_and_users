import 'package:flutter/material.dart';
import 'package:innolab_app/utils/constant/colors.dart';

class ALoginButton extends StatefulWidget {
  final String text;
  final Widget icon;
  final VoidCallback onTap;
  final Color? iconBgColor;

  const ALoginButton({
    super.key,
    required this.text,
    required this.icon,
    required this.onTap,
    this.iconBgColor,
  });

  @override
  State<ALoginButton> createState() => _ALoginButtonState();
}

class _ALoginButtonState extends State<ALoginButton> {

  bool isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovering = true),
      onExit: (_) => setState(() => isHovering = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 55,
          padding: const EdgeInsets.symmetric(horizontal: 18),
          margin: const EdgeInsets.only(bottom: 24),
          decoration: BoxDecoration(
            color: isHovering ? AColors.softgrey : Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isHovering
                  ? Colors.grey.shade400
                  : Colors.grey.shade300,
            ),
            boxShadow: isHovering
                ? [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 3),
                    )
                  ]
                : [],
          ),
          child: Row(
            children: [

              /// ICON
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: widget.iconBgColor,
                  shape: BoxShape.circle,
                ),
                child: Center(child: widget.icon),
              ),

              const SizedBox(width: 16),

              /// TEXT
              Text(
                widget.text,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


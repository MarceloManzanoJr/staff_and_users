import 'package:flutter/material.dart';
import 'package:innolab_app/common/widgets/layouts/header/header.dart';
import 'package:innolab_app/common/widgets/layouts/sidebars/sidebar.dart';

class DesktopLayout extends StatelessWidget {
  DesktopLayout({super.key, this.body});

  final Widget? body;

  @override
  Widget build(BuildContext context) {
    return Scaffold(

      body: Row(
        children: [
          const Expanded(child: ASideBar()),
          Expanded(
            flex: 5,
            child: Column(
              children: [
                // Header
                const AHeader(),
                // Body
                body ?? const SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

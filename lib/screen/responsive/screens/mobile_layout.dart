import 'package:flutter/material.dart';
import 'package:innolab_app/common/widgets/layouts/header/header.dart';
import 'package:innolab_app/common/widgets/layouts/sidebars/sidebar.dart';

class MobileLayout extends StatelessWidget {
  MobileLayout({super.key, this.body});

  final Widget? body;
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      key: scaffoldKey,
      drawer: const ASideBar(),
      appBar: AHeader(scaffoldKey: scaffoldKey),
      body: body ?? Container(),

      
    );
  }
}

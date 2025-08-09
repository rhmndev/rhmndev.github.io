import 'package:flutter/material.dart';

import '../constants/colors.dart';
import '../constants/size.dart';
import '../widgets/drawer_mobile.dart';
import '../widgets/header_desktop.dart';
import '../widgets/header_mobile.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final scaffoldKey = GlobalKey<ScaffoldState>();
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return Scaffold(
          key: scaffoldKey,
          backgroundColor: CustomColor.scaffoldBg,
          endDrawer: constraints.maxWidth >= kMinDesktopWidth
              ? null
              : const DrawerMobile(),

          body: ListView(
            scrollDirection: Axis.vertical,
            children: [
              // Main
              if (constraints.maxWidth > kMinDesktopWidth)
                const HeaderDesktop()
              else
                HeaderMobile(
                  onLogoTap: () {},
                  onMenuTap: () {
                    // openEndDrawer will be open from left LTR layouting
                    scaffoldKey.currentState?.openEndDrawer();
                  },
                ),

              Container(
                child: Row(
                  children: [
                    Column(
                      children: [
                        Text("Hi,\nI'm Rahman Nurhadi\nA Flutter Developer"),
                        ElevatedButton(
                          onPressed: () {},
                          child: Text("Get In Touch"),
                        ),
                      ],
                    ),
                    Image.asset(
                      'assets/flutter-bird.png',
                      width: 600,
                      height: 600,
                    ),
                  ],
                ),
              ),

              //Skills
              Container(
                height: 500,
                width: double.maxFinite,
                color: Colors.blueGrey,
              ),
              // // Projects
              // Container(
              //   height: 500,
              //   width: double.maxFinite,
              //   color: Colors.blueGrey,
              // ),
              // Contact
              Container(height: 500, width: double.maxFinite),
              // Footer
              Container(
                height: 500,
                width: double.maxFinite,
                color: Colors.blueGrey,
              ),
            ],
          ),
        );
      },
    );
  }
}

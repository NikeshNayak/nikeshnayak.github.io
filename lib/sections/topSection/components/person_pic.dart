import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

class PersonPic extends StatelessWidget {
  const PersonPic({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: _PersonPicMobileView(),
      mediumScreen: _PersonPicTabletView(),
      largeScreen: _PersonPicDesktopView(),
    );
  }
}

class _PersonPicMobileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2.0,
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10.0,
                color: Colors.white,
              )
            ],
          ),
          padding: const EdgeInsets.all(2.0),
          child: CircleAvatar(
            radius: 60,
            backgroundColor: Colors.white,
            // backgroundColor: Color(0xFFFFE0E0),
            // backgroundImage: const AssetImage("assets/images/bg5.jpg"),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(60),
              child: Image.asset(
                "assets/images/profile_pic.png",
                height: 120,
                width: double.maxFinite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PersonPicTabletView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2.0,
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10.0,
                color: Colors.white,
              )
            ],
          ),
          padding: const EdgeInsets.all(2.0),
          child: CircleAvatar(
            radius: 120,
            backgroundColor: Colors.white,
            // backgroundColor: Color(0xFFFFE0E0),
            // backgroundImage: const AssetImage("assets/images/bg5.jpg"),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(120),
              child: Image.asset(
                "assets/images/profile_pic.png",
                height: 240,
                width: double.maxFinite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PersonPicDesktopView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2.0,
            ),
            boxShadow: const [
              BoxShadow(
                blurRadius: 10.0,
                color: Colors.white,
              )
            ],
          ),
          padding: const EdgeInsets.all(2.0),
          child: CircleAvatar(
            radius: 160,
            backgroundColor: Colors.white,
            // backgroundColor: Color(0xFFFFE0E0),
            // backgroundImage: const AssetImage("assets/images/bg5.jpg"),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(160),
              child: Image.asset(
                "assets/images/profile_pic.png",
                height: 320,
                width: double.maxFinite,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

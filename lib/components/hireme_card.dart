import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';
import 'package:url_launcher/url_launcher.dart';

import '../constants.dart';
import 'default_button.dart';

class HireMeCard extends StatelessWidget {
  const HireMeCard({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      smallScreen: _HireMeMobileView(),
      mediumScreen: _HireMeTabletView(),
      largeScreen: _HireMeDesktopView(),
    );
  }
}

class _HireMeMobileView extends StatelessWidget {
  const _HireMeMobileView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kDefaultPadding + 5),
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [kDefaultShadow],
      ),
      child: Column(
        children: [
          Image.asset(
            "assets/images/email.png",
            height: 50,
            width: 50,
          ),
          const SizedBox(height: 12),
          const Text(
            "Starting New Project?",
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            "Get an estimate for the new project",
            style: TextStyle(
              fontWeight: FontWeight.w200,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              DefaultButton(
                text: "Hire Me!",
                imageSrc: "assets/images/hand.png",
                press: () {
                  launchUrl(Uri.parse("https://www.upwork.com/freelancers/~018d40d619cf1e7fe5"));
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HireMeTabletView extends StatelessWidget {
  const _HireMeTabletView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kDefaultPadding + 10),
      margin: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [kDefaultShadow],
      ),
      child: Row(
        children: [
          Image.asset(
            "assets/images/email.png",
            height: 60,
            width: 60,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 10),
            child: SizedBox(
              height: 80,
              child: VerticalDivider(),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Starting New Project?",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 10),
                Text(
                  "Get an estimate for the new project",
                  style: TextStyle(
                    fontWeight: FontWeight.w200,
                  ),
                )
              ],
            ),
          ),
          DefaultButton(
            text: "Hire Me!",
            imageSrc: "assets/images/hand.png",
            press: () {
              launchUrl(Uri.parse("https://www.upwork.com/freelancers/~018d40d619cf1e7fe5"));
            },
          )
        ],
      ),
    );
  }
}

class _HireMeDesktopView extends StatelessWidget {
  const _HireMeDesktopView();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(kDefaultPadding * 2),
      margin: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 4),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [kDefaultShadow],
      ),
      child: Row(
        children: [
          Image.asset(
            "assets/images/email.png",
            height: 80,
            width: 80,
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: SizedBox(
              height: 80,
              child: VerticalDivider(),
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: const [
                Text(
                  "Starting New Project?",
                  style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: kDefaultPadding / 2),
                Text(
                  "Get an estimate for the new project",
                  style: TextStyle(fontWeight: FontWeight.w200),
                )
              ],
            ),
          ),
          DefaultButton(
            text: "Hire Me!",
            imageSrc: "assets/images/hand.png",
            press: () {
              launchUrl(Uri.parse("https://www.upwork.com/freelancers/~018d40d619cf1e7fe5"));
            },
          )
        ],
      ),
    );
  }
}

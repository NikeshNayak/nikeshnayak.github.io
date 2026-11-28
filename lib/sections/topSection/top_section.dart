import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import '../../constants.dart';
import 'components/logo_blur_box.dart';
import 'components/menu.dart';

class TopSection extends StatelessWidget {
  final GlobalKey topSectionKey;
  final GlobalKey aboutSectionKey;
  final GlobalKey servicesSectionKey;
  final GlobalKey workSectionKey;
  final GlobalKey feedbackSectionKey;
  final GlobalKey contactSectionKey;

  const TopSection({
    super.key,
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return ResponsiveLayout(
      smallScreen: _TopSectionMobileView(
        size: size,
        topSectionKey: topSectionKey,
        aboutSectionKey: aboutSectionKey,
        servicesSectionKey: servicesSectionKey,
        workSectionKey: workSectionKey,
        feedbackSectionKey: feedbackSectionKey,
        contactSectionKey: contactSectionKey,
      ),
      mediumScreen: _TopSectionTabletView(
        size: size,
        topSectionKey: topSectionKey,
        aboutSectionKey: aboutSectionKey,
        servicesSectionKey: servicesSectionKey,
        workSectionKey: workSectionKey,
        feedbackSectionKey: feedbackSectionKey,
        contactSectionKey: contactSectionKey,
      ),
      largeScreen: _TopSectionDesktopView(
        size: size,
        topSectionKey: topSectionKey,
        aboutSectionKey: aboutSectionKey,
        servicesSectionKey: servicesSectionKey,
        workSectionKey: workSectionKey,
        feedbackSectionKey: feedbackSectionKey,
        contactSectionKey: contactSectionKey,
      ),
    );
  }
}

class _TopSectionMobileView extends StatelessWidget {
  const _TopSectionMobileView({
    required this.size,
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  final Size size;
  final GlobalKey<State<StatefulWidget>> topSectionKey;
  final GlobalKey<State<StatefulWidget>> aboutSectionKey;
  final GlobalKey<State<StatefulWidget>> servicesSectionKey;
  final GlobalKey<State<StatefulWidget>> workSectionKey;
  final GlobalKey<State<StatefulWidget>> feedbackSectionKey;
  final GlobalKey<State<StatefulWidget>> contactSectionKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(maxHeight: 450, minHeight: 450),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        image: const DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/bg5.jpg"),
        ),
      ),
      child: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        child: LogoAndBlurBox(size: size),
      ),
    );
  }
}

class _TopSectionTabletView extends StatelessWidget {
  const _TopSectionTabletView({
    required this.size,
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  final Size size;
  final GlobalKey<State<StatefulWidget>> topSectionKey;
  final GlobalKey<State<StatefulWidget>> aboutSectionKey;
  final GlobalKey<State<StatefulWidget>> servicesSectionKey;
  final GlobalKey<State<StatefulWidget>> workSectionKey;
  final GlobalKey<State<StatefulWidget>> feedbackSectionKey;
  final GlobalKey<State<StatefulWidget>> contactSectionKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      constraints: BoxConstraints(
        maxHeight: size.height * 0.55,
        minHeight: size.height * 0.55,
      ),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        image: const DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/bg5.jpg"),
        ),
      ),
      child: Container(
        width: double.maxFinite,
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        child: LogoAndBlurBox(size: size),
      ),
    );
  }
}

class _TopSectionDesktopView extends StatelessWidget {
  const _TopSectionDesktopView({
    required this.size,
    required this.topSectionKey,
    required this.aboutSectionKey,
    required this.servicesSectionKey,
    required this.workSectionKey,
    required this.feedbackSectionKey,
    required this.contactSectionKey,
  });

  final Size size;
  final GlobalKey<State<StatefulWidget>> topSectionKey;
  final GlobalKey<State<StatefulWidget>> aboutSectionKey;
  final GlobalKey<State<StatefulWidget>> servicesSectionKey;
  final GlobalKey<State<StatefulWidget>> workSectionKey;
  final GlobalKey<State<StatefulWidget>> feedbackSectionKey;
  final GlobalKey<State<StatefulWidget>> contactSectionKey;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      constraints: const BoxConstraints(maxHeight: 700, minHeight: 700),
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.amber.shade50,
        image: const DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/bg5.jpg"),
        ),
      ),
      child: SizedBox(
        width: double.maxFinite,
        child: Stack(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 3),
              child: LogoAndBlurBox(size: size),
            ),
            Positioned(
              bottom: 0,
              child: Menu(
                topSectionKey: topSectionKey,
                aboutSectionKey: aboutSectionKey,
                servicesSectionKey: servicesSectionKey,
                workSectionKey: workSectionKey,
                feedbackSectionKey: feedbackSectionKey,
                contactSectionKey: contactSectionKey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

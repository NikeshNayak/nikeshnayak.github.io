import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import '../../../constants.dart';

class AboutSectionText extends StatelessWidget {
  const AboutSectionText({
    Key? key,
    required this.text,
  }) : super(key: key);

  final String text;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w200,
            color: kTextColor,
            height: 2,
          ),
          textAlign: TextAlign.justify,
        ),
      ),
      mediumScreen: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w200,
            color: kTextColor,
            height: 2,
          ),
          textAlign: TextAlign.justify,
        ),
      ),
      largeScreen: Padding(
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        child: Text(
          text,
          style: const TextStyle(
            fontWeight: FontWeight.w200,
            color: kTextColor,
            height: 2,
          ),
          textAlign: TextAlign.justify,
        ),
      ),
    );
  }
}

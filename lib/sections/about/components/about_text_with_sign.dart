import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import '../../../constants.dart';

class AboutTextWithSign extends StatelessWidget {
  const AboutTextWithSign({
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: Column(
        children: [
          Text(
            "About my story",
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 28,
                ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: kDefaultPadding),
        ],
      ),
      mediumScreen: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "About my story",
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
              fontSize: 34,
                ),
          ),
          const SizedBox(height: kDefaultPadding),
        ],
      ),
      largeScreen: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "About \nmy story",
            style: Theme.of(context).textTheme.displayMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
          ),
          const SizedBox(height: kDefaultPadding * 2),
        ],
      ),
    );
  }
}

import 'package:flutter/material.dart';
import 'package:my_portfolio/components/my_outline_button.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/global_strings.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';
import 'package:url_launcher/url_launcher.dart';

import 'components/about_section_text.dart';
import 'components/about_text_with_sign.dart';
import 'components/experience_card.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      smallScreen: _AboutMobileView(),
      mediumScreen: _AboutTabletView(),
      largeScreen: _AboutDesktopView(),
    );
  }
}

class _AboutMobileView extends StatelessWidget {
  const _AboutMobileView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Column(
        children: [
          const AboutTextWithSign(),
          AboutSectionText(
            text: GlobalStrings.aboutUsText1,
          ),
          const SizedBox(height: kDefaultPadding),
          const ExperienceCard(
            numOfExp: "05",
          ),
          const SizedBox(height: kDefaultPadding),
          AboutSectionText(
            text: GlobalStrings.aboutUsText2,
          ),
          const SizedBox(height: kDefaultPadding * 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyOutlineButton(
                imageSrc: "assets/images/hand.png",
                text: "Hire Me!",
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

class _AboutTabletView extends StatelessWidget {
  const _AboutTabletView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Column(
        children: [
          const AboutTextWithSign(),
          AboutSectionText(
            text: GlobalStrings.aboutUsText1,
          ),
          const SizedBox(height: kDefaultPadding),
          const ExperienceCard(
            numOfExp: "05",
          ),
          const SizedBox(height: kDefaultPadding),
          AboutSectionText(
            text: GlobalStrings.aboutUsText2,
          ),
          const SizedBox(height: kDefaultPadding * 2),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyOutlineButton(
                imageSrc: "assets/images/hand.png",
                text: "Hire Me!",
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

class _AboutDesktopView extends StatelessWidget {
  const _AboutDesktopView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding * 2),
      constraints: const BoxConstraints(maxWidth: 1110),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const AboutTextWithSign(),
              Expanded(
                child: AboutSectionText(
                  text: GlobalStrings.aboutUsText1,
                ),
              ),
              const ExperienceCard(
                numOfExp: "05",
              ),
              Expanded(
                child: AboutSectionText(
                  text: GlobalStrings.aboutUsText2,
                ),
              ),
            ],
          ),
          const SizedBox(height: kDefaultPadding * 3),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MyOutlineButton(
                imageSrc: "assets/images/hand.png",
                text: "Hire Me!",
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

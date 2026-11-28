import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import '../constants.dart';

class SectionTitle extends StatelessWidget {
  const SectionTitle({
    Key? key,
    required this.title,
    required this.subTitle,
    required this.color,
  }) : super(key: key);

  final String title, subTitle;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: _SectionTitleMobileView(
        color: color,
        subTitle: subTitle,
        title: title,
      ),
      mediumScreen: _SectionTitleTabletView(
        color: color,
        subTitle: subTitle,
        title: title,
      ),
      largeScreen: _SectionTitleDesktopView(
        color: color,
        subTitle: subTitle,
        title: title,
      ),
    );
  }
}

class _SectionTitleMobileView extends StatelessWidget {
  const _SectionTitleMobileView({
    required this.color,
    required this.subTitle,
    required this.title,
  });

  final Color color;
  final String subTitle;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: kDefaultPadding),
            padding: const EdgeInsets.only(bottom: 55),
            width: 8,
            height: 80,
            color: Colors.black,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                subTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w200,
                  color: kTextColor,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 32,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class _SectionTitleTabletView extends StatelessWidget {
  const _SectionTitleTabletView({
    required this.color,
    required this.subTitle,
    required this.title,
  });

  final Color color;
  final String subTitle;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: kDefaultPadding),
            padding: const EdgeInsets.only(bottom: 62),
            width: 8,
            height: 80,
            color: Colors.black,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                subTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w200,
                  color: kTextColor,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                  fontSize: 40,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class _SectionTitleDesktopView extends StatelessWidget {
  const _SectionTitleDesktopView({
    required this.color,
    required this.subTitle,
    required this.title,
  });

  final Color color;
  final String subTitle;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      child: Row(
        children: [
          Container(
            margin: const EdgeInsets.only(right: kDefaultPadding),
            padding: const EdgeInsets.only(bottom: 72),
            width: 8,
            height: 100,
            color: Colors.black,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: color,
              ),
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Text(
                subTitle,
                style: const TextStyle(
                  fontWeight: FontWeight.w200,
                  color: kTextColor,
                ),
              ),
              Text(
                title,
                style: Theme.of(context).textTheme.displayMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
              )
            ],
          )
        ],
      ),
    );
  }
}

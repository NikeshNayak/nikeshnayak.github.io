import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import '../../../constants.dart';
import 'person_pic.dart';

class GlassContent extends StatelessWidget {
  const GlassContent({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: _GlassContentMobileView(size: size),
      mediumScreen: _GlassContentTabletView(size: size),
      largeScreen: _GlassContentDesktopView(size: size),
    );
  }
}

class _GlassContentMobileView extends StatelessWidget {
  const _GlassContentMobileView({
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: kDefaultPadding + 10,
          ),
          constraints: BoxConstraints(
            maxWidth: double.maxFinite,
            maxHeight: size.height * 0.45,
          ),
          width: double.infinity,
          color: Colors.white.withOpacity(0),
          child: FittedBox(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 40),
                const PersonPic(),
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                      "Hello There!",
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: Colors.white,
                            fontSize: 20,
                            height: 1.5,
                          ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      "Nikesh Nayak",
                      style: TextStyle(
                        fontSize: 36,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      "Expert Mobile App Developer",
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: Colors.white,
                            fontSize: 20,
                            height: 1.5,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    Text(
                      "Android | iOS | Flutter",
                      style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                            color: Colors.white,
                            fontSize: 18,
                            height: 1.5,
                          ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 100),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _GlassContentTabletView extends StatelessWidget {
  const _GlassContentTabletView({
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: kDefaultPadding * 2,
          ),
          constraints: BoxConstraints(
            maxWidth: double.maxFinite,
            maxHeight: size.height * 0.50,
          ),
          width: double.infinity,
          color: Colors.white.withOpacity(0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 40),
              const PersonPic(),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    "Hello There!",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontSize: 22,
                          height: 1.5,
                        ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    "Nikesh Nayak",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Expert Mobile App Developer",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontSize: 22,
                          height: 1.5,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  Text(
                    "Android | iOS | Flutter",
                    style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                          color: Colors.white,
                          fontSize: 20,
                          height: 1.5,
                        ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _GlassContentDesktopView extends StatelessWidget {
  const _GlassContentDesktopView({
    required this.size,
  });

  final Size size;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(10),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 8, sigmaY: 8),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: kDefaultPadding * 2,
          ),
          constraints: BoxConstraints(
            maxWidth: double.maxFinite,
            maxHeight: size.height * 0.7,
          ),
          width: double.infinity,
          color: Colors.white.withOpacity(0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 100),
                      Text(
                        "Hello There!",
                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: Colors.white,
                            ),
                      ),
                      const Text(
                        "Nikesh Nayak",
                        style: TextStyle(
                          fontSize: 90,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                          height: 1.5,
                        ),
                      ),
                      Text(
                        "Expert Mobile App Developer | Android | iOS | Flutter",
                        style: Theme.of(context).textTheme.headlineSmall!.copyWith(
                              color: Colors.white,
                            ),
                      ),
                      const SizedBox(height: 100),
                    ],
                  ),
                  const PersonPic(),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

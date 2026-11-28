import 'package:flutter/material.dart';
import 'package:my_portfolio/components/section_title.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/models/service.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import 'components/service_card.dart';

class ServiceSection extends StatelessWidget {
  const ServiceSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      smallScreen: _ServiceMobileView(),
      mediumScreen: _ServiceTabletView(),
      largeScreen: _ServiceDesktopView(),
    );
  }
}

class _ServiceMobileView extends StatelessWidget {
  const _ServiceMobileView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Column(
        children: [
          const SectionTitle(
            color: Color(0xFFFF0000),
            title: "Service Offerings",
            subTitle: "My Strong Arenas",
          ),
          SizedBox(
            height: 350,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 5),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => ServiceCard(index: index),
              separatorBuilder: (context, index) => const SizedBox(width: 20),
              itemCount: services.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceTabletView extends StatelessWidget {
  const _ServiceTabletView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
      child: Column(
        children: [
          const SectionTitle(
            color: Color(0xFFFF0000),
            title: "Service Offerings",
            subTitle: "My Strong Arenas",
          ),
          SizedBox(
            height: 350,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding + 10),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => ServiceCard(index: index),
              separatorBuilder: (context, index) => const SizedBox(width: 20),
              itemCount: services.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _ServiceDesktopView extends StatelessWidget {
  const _ServiceDesktopView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: kDefaultPadding * 2),
      padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 4),
      child: Column(
        children: [
          const SectionTitle(
            color: Color(0xFFFF0000),
            title: "Service Offerings",
            subTitle: "My Strong Arenas",
          ),
          SizedBox(
            height: 350,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 25),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) => ServiceCard(index: index),
              separatorBuilder: (context, index) => const SizedBox(width: 20),
              itemCount: services.length,
            ),
          ),
        ],
      ),
    );
  }
}

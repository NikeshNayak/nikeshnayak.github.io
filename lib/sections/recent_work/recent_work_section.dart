import 'package:flutter/material.dart';
import 'package:my_portfolio/components/hireme_card.dart';
import 'package:my_portfolio/components/section_title.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/models/recent_work.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import 'components/recent_work_card.dart';

class WorkSection extends StatelessWidget {
  const WorkSection({super.key});

  @override
  Widget build(BuildContext context) {
    return const ResponsiveLayout(
      smallScreen: _WorkMobileView(),
      mediumScreen: _WorkTabletView(),
      largeScreen: _WorkDesktopView(),
    );
  }
}

class _WorkMobileView extends StatelessWidget {
  const _WorkMobileView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: kDefaultPadding * 6),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF7E8FF).withOpacity(0.3),
        image: const DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/recent_work_bg.png"),
        ),
      ),
      child: Column(
        children: [
          Transform.translate(
            offset: const Offset(0, -80),
            child: const HireMeCard(),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: SectionTitle(
              title: "Portfolio",
              subTitle: "My Strong Arenas",
              color: Color(0xFFFFB100),
            ),
          ),
          const SizedBox(height: kDefaultPadding * 1.5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return WorkCard(
                  index: index,
                  press: () {},
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 20);
              },
              itemCount: workList.length,
            ),
          ),
          const SizedBox(height: kDefaultPadding * 3),
        ],
      ),
    );
  }
}

class _WorkTabletView extends StatelessWidget {
  const _WorkTabletView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: kDefaultPadding * 6),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF7E8FF).withOpacity(0.3),
        image: const DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/recent_work_bg.png"),
        ),
      ),
      child: Column(
        children: [
          Transform.translate(
            offset: const Offset(0, -80),
            child: const HireMeCard(),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kDefaultPadding),
            child: SectionTitle(
              title: "Portfolio",
              subTitle: "My Strong Arenas",
              color: Color(0xFFFFB100),
            ),
          ),
          const SizedBox(height: kDefaultPadding * 1.5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding + 15),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return WorkCard(
                  index: index,
                  press: () {},
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 20);
              },
              itemCount: workList.length,
            ),
          ),
          const SizedBox(height: kDefaultPadding * 5),
        ],
      ),
    );
  }
}

class _WorkDesktopView extends StatelessWidget {
  const _WorkDesktopView();

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: kDefaultPadding * 6),
      width: double.infinity,
      decoration: BoxDecoration(
        color: const Color(0xFFF7E8FF).withOpacity(0.3),
        image: const DecorationImage(
          fit: BoxFit.cover,
          image: AssetImage("assets/images/recent_work_bg.png"),
        ),
      ),
      child: Column(
        children: [
          Transform.translate(
            offset: const Offset(0, -80),
            child: const HireMeCard(),
          ),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: kDefaultPadding * 4),
            child: SectionTitle(
              title: "Portfolio",
              subTitle: "My Strong Arenas",
              color: Color(0xFFFFB100),
            ),
          ),
          const SizedBox(height: kDefaultPadding * 1.5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding * 3),
            child: ListView.separated(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return WorkCard(
                  index: index,
                  press: () {},
                );
              },
              separatorBuilder: (context, index) {
                return const SizedBox(height: 20);
              },
              itemCount: workList.length,
            ),
          ),
          const SizedBox(height: kDefaultPadding * 5),
        ],
      ),
    );
  }
}

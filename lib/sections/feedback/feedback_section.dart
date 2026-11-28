import 'package:flutter/material.dart';
import 'package:my_portfolio/components/section_title.dart';
import 'package:my_portfolio/constants.dart';
import 'package:my_portfolio/models/feedback.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import 'components/feedback_card.dart';

class FeedbackSection extends StatelessWidget {
  const FeedbackSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: _FeedbackMobileView(),
      mediumScreen: _FeedbackTabletView(),
      largeScreen: _FeedbackDesktopView(),
    );
  }
}

class _FeedbackMobileView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: kDefaultPadding,
        horizontal: kDefaultPadding,
      ),
      child: Column(
        children: [
          const SectionTitle(
            title: "Feedback Received",
            subTitle: "Client’s testimonials that inspired me a lot",
            color: Color(0xFF00B1FF),
          ),
          const SizedBox(height: kDefaultPadding * 2),
          SizedBox(
            height: 500,
            child: ListView.separated(
              padding: const EdgeInsets.only(top: 60),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return FeedbackCard(index: index);
              },
              separatorBuilder: (context, index) => const SizedBox(width: 30),
              itemCount: feedbacks.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackTabletView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: kDefaultPadding * 2,
        horizontal: kDefaultPadding,
      ),
      child: Column(
        children: [
          const SectionTitle(
            title: "Feedback Received",
            subTitle: "Client’s testimonials that inspired me a lot",
            color: Color(0xFF00B1FF),
          ),
          const SizedBox(height: kDefaultPadding * 2),
          SizedBox(
            height: 500,
            child: ListView.separated(
              padding: const EdgeInsets.only(top: 60),
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return FeedbackCard(index: index);
              },
              separatorBuilder: (context, index) => const SizedBox(width: 30),
              itemCount: feedbacks.length,
            ),
          ),
        ],
      ),
    );
  }
}

class _FeedbackDesktopView extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: kDefaultPadding * 2.5, horizontal: kDefaultPadding * 4),
      child: Column(
        children: [
          const SectionTitle(
            title: "Feedback Received",
            subTitle: "Client’s testimonials that inspired me a lot",
            color: Color(0xFF00B1FF),
          ),
          const SizedBox(height: kDefaultPadding * 4),
          SizedBox(
            height: 440,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemBuilder: (context, index) {
                return FeedbackCard(index: index);
              },
              separatorBuilder: (context, index) => const SizedBox(width: 30),
              itemCount: feedbacks.length,
            ),
          ),
        ],
      ),
    );
  }
}

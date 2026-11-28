import 'package:flutter/material.dart';
import 'package:my_portfolio/models/feedback.dart';
import 'package:my_portfolio/sections/responsive_layout.dart';

import '../../../constants.dart';

class FeedbackCard extends StatefulWidget {
  const FeedbackCard({
    Key? key,
    required this.index,
  }) : super(key: key);

  final int index;

  @override
  FeedbackCardState createState() => FeedbackCardState();
}

class FeedbackCardState extends State<FeedbackCard> {
  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: _FeedbackMobileView(index: widget.index),
      mediumScreen: _FeedbackMobileView(index: widget.index),
      largeScreen: _FeedbackDesktopView(index: widget.index),
    );
  }
}

class _FeedbackMobileView extends StatefulWidget {
  final int index;

  const _FeedbackMobileView({Key? key, required this.index}) : super(key: key);

  @override
  State<_FeedbackMobileView> createState() => _FeedbackMobileViewState();
}

class _FeedbackMobileViewState extends State<_FeedbackMobileView> {
  Duration duration = const Duration(milliseconds: 200);
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      hoverColor: Colors.transparent,
      onHover: (value) {
        setState(() {
          isHover = value;
        });
      },
      child: AnimatedContainer(
        duration: duration,
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        width: 350,
        clipBehavior: Clip.none,
        decoration: BoxDecoration(
          color: feedbacks[widget.index].color,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [if (isHover) kDefaultCardShadow],
        ),
        child: Column(
          children: [
            Transform.translate(
              offset: const Offset(0, -55),
              child: AnimatedContainer(
                duration: duration,
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 10),
                  boxShadow: [if (!isHover) kDefaultCardShadow],
                  image: DecorationImage(
                    image: AssetImage(feedbacks[widget.index].userPic),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                feedbacks[widget.index].review,
                style: const TextStyle(
                  color: kTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(height: kDefaultPadding),
            Text(
              feedbacks[widget.index].name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: kDefaultPadding * 2),
          ],
        ),
      ),
    );
  }
}

class _FeedbackTabletView extends StatefulWidget {
  final int index;

  const _FeedbackTabletView({Key? key, required this.index}) : super(key: key);

  @override
  State<_FeedbackTabletView> createState() => _FeedbackTabletViewState();
}

class _FeedbackTabletViewState extends State<_FeedbackTabletView> {
  Duration duration = const Duration(milliseconds: 200);
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      hoverColor: Colors.transparent,
      onHover: (value) {
        setState(() {
          isHover = value;
        });
      },
      child: AnimatedContainer(
        duration: duration,
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        width: 350,
        clipBehavior: Clip.none,
        decoration: BoxDecoration(
          color: feedbacks[widget.index].color,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [if (isHover) kDefaultCardShadow],
        ),
        child: Column(
          children: [
            Transform.translate(
              offset: const Offset(0, -55),
              child: AnimatedContainer(
                duration: duration,
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 10),
                  boxShadow: [if (!isHover) kDefaultCardShadow],
                  image: DecorationImage(
                    image: AssetImage(feedbacks[widget.index].userPic),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                feedbacks[widget.index].review,
                style: const TextStyle(
                  color: kTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(height: kDefaultPadding),
            Text(
              feedbacks[widget.index].name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: kDefaultPadding * 2),
          ],
        ),
      ),
    );
  }
}


class _FeedbackDesktopView extends StatefulWidget {
  final int index;

  const _FeedbackDesktopView({Key? key, required this.index}) : super(key: key);

  @override
  State<_FeedbackDesktopView> createState() => _FeedbackDesktopViewState();
}

class _FeedbackDesktopViewState extends State<_FeedbackDesktopView> {
  Duration duration = const Duration(milliseconds: 200);
  bool isHover = false;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      hoverColor: Colors.transparent,
      onHover: (value) {
        setState(() {
          isHover = value;
        });
      },
      child: AnimatedContainer(
        duration: duration,
        padding: const EdgeInsets.symmetric(horizontal: kDefaultPadding),
        width: 350,
        decoration: BoxDecoration(
          color: feedbacks[widget.index].color,
          borderRadius: BorderRadius.circular(10),
          boxShadow: [if (isHover) kDefaultCardShadow],
        ),
        child: Column(
          children: [
            Transform.translate(
              offset: const Offset(0, -55),
              child: AnimatedContainer(
                duration: duration,
                height: 100,
                width: 100,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 10),
                  boxShadow: [if (!isHover) kDefaultCardShadow],
                  image: DecorationImage(
                    image: AssetImage(feedbacks[widget.index].userPic),
                  ),
                ),
              ),
            ),
            Expanded(
              child: Text(
                feedbacks[widget.index].review,
                style: const TextStyle(
                  color: kTextColor,
                  fontSize: 16,
                  fontWeight: FontWeight.w300,
                  fontStyle: FontStyle.italic,
                  height: 1.0,
                ),
              ),
            ),
            const SizedBox(height: kDefaultPadding),
            Text(
              feedbacks[widget.index].name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: kDefaultPadding * 2),
          ],
        ),
      ),
    );
  }
}

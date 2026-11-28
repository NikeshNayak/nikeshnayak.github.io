import 'package:flutter/material.dart';

import '../../responsive_layout.dart';
import 'glass_content.dart';

class LogoAndBlurBox extends StatelessWidget {
  const LogoAndBlurBox({
    Key? key,
    required this.size,
  }) : super(key: key);

  final Size size;

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      smallScreen: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Spacer(),
          GlassContent(size: size),
          const Spacer(),
        ],
      ),
      mediumScreen: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Spacer(),
          GlassContent(size: size),
          const Spacer(),
        ],
      ),
      largeScreen: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          const Spacer(),
          GlassContent(size: size),
          const Spacer(flex: 2),
        ],
      ),
    );
  }
}

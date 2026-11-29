import 'package:flutter/widgets.dart';

enum ScreenSize { mobile, tablet, desktop }

const mobileMaxWidth = 700.0;
const desktopMinWidth = 1100.0;
const contentMaxWidth = 1100.0;

ScreenSize screenSizeFor(double width) {
  if (width < mobileMaxWidth) return ScreenSize.mobile;
  if (width < desktopMinWidth) return ScreenSize.tablet;
  return ScreenSize.desktop;
}

ScreenSize screenSizeOf(BuildContext context) =>
    screenSizeFor(MediaQuery.sizeOf(context).width);

/// Horizontal page padding per breakpoint.
double pagePaddingOf(BuildContext context) => switch (screenSizeOf(context)) {
      ScreenSize.mobile => 20,
      ScreenSize.tablet => 40,
      ScreenSize.desktop => 48,
    };

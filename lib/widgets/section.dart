import 'package:flutter/material.dart';

import '../responsive.dart';
import '../theme/app_colors.dart';
import 'reveal_on_scroll.dart';

/// A page section: centred at [contentMaxWidth] with an eyebrow + title header.
class Section extends StatelessWidget {
  const Section({
    super.key,
    required this.id,
    required this.title,
    this.eyebrow,
    required this.child,
  });

  final String id;
  final String title;
  final String? eyebrow;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final isMobile = screenSizeOf(context) == ScreenSize.mobile;
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: pagePaddingOf(context),
        vertical: isMobile ? 48 : 80,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: contentMaxWidth),
          child: RevealOnScroll(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (eyebrow != null) ...[
                  Text(
                    eyebrow!.toUpperCase(),
                    style: text.labelMedium!.copyWith(
                      color: AppColors.accent,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                Text(
                  title,
                  key: ValueKey('section-title-$id'),
                  style: isMobile ? text.headlineMedium : text.displaySmall,
                ),
                SizedBox(height: isMobile ? 28 : 40),
                child,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

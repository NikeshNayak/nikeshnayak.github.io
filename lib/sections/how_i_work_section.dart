import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/hover_card.dart';

/// Four numbered cards: 4 across desktop, 2 tablet, 1 mobile.
class HowIWorkSection extends StatelessWidget {
  const HowIWorkSection({super.key, required this.principles});

  final List<WorkPrinciple> principles;

  static const _gap = 20.0;

  @override
  Widget build(BuildContext context) {
    final columns = switch (screenSizeOf(context)) {
      ScreenSize.desktop => 4,
      ScreenSize.tablet => 2,
      ScreenSize.mobile => 1,
    };
    final text = Theme.of(context).textTheme;
    return LayoutBuilder(
      builder: (context, c) {
        final width = (c.maxWidth - _gap * (columns - 1)) / columns;
        return Wrap(
          spacing: _gap,
          runSpacing: _gap,
          children: [
            for (var i = 0; i < principles.length; i++)
              SizedBox(
                width: width,
                child: HoverCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        (i + 1).toString().padLeft(2, '0'),
                        style: text.headlineMedium!.copyWith(color: AppColors.highlight),
                      ),
                      const SizedBox(height: 12),
                      Text(principles[i].title, style: text.titleMedium),
                      const SizedBox(height: 8),
                      Text(
                        principles[i].body,
                        style: text.bodyMedium!.copyWith(color: AppColors.textMuted),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

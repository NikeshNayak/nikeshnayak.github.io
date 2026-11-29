import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../responsive.dart';
import '../widgets/hover_card.dart';
import '../widgets/tag_chip.dart';

/// Skill groups as cards: 3 columns desktop, 2 tablet, 1 mobile.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key, required this.skills});

  final List<SkillGroup> skills;

  static const _gap = 20.0;

  @override
  Widget build(BuildContext context) {
    final columns = switch (screenSizeOf(context)) {
      ScreenSize.desktop => 3,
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
            for (final g in skills)
              SizedBox(
                width: width,
                child: HoverCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(g.name, style: text.titleMedium),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [for (final s in g.skills) TagChip(s)],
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

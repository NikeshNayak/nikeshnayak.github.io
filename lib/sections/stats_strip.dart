import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../responsive.dart';
import '../theme/app_colors.dart';

class StatsStrip extends StatelessWidget {
  const StatsStrip({super.key, required this.stats});

  final List<Stat> stats;

  @override
  Widget build(BuildContext context) {
    if (stats.isEmpty) return const SizedBox.shrink();
    final isMobile = screenSizeOf(context) == ScreenSize.mobile;
    final text = Theme.of(context).textTheme;
    final columns = isMobile ? 2 : stats.length;
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: pagePaddingOf(context)),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: contentMaxWidth),
          child: Container(
            padding: EdgeInsets.symmetric(vertical: isMobile ? 20 : 28, horizontal: 12),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border),
            ),
            child: LayoutBuilder(
              builder: (context, c) {
                final cellWidth = c.maxWidth / columns;
                return Wrap(
                  runSpacing: 20,
                  children: [
                    for (final s in stats)
                      SizedBox(
                        width: cellWidth,
                        child: Column(
                          children: [
                            Text(
                              s.value,
                              style: (isMobile ? text.headlineMedium : text.displaySmall)!
                                  .copyWith(color: AppColors.highlight),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              s.label,
                              textAlign: TextAlign.center,
                              style: text.bodySmall,
                            ),
                          ],
                        ),
                      ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}

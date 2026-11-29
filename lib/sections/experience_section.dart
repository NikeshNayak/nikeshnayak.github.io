import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../theme/app_colors.dart';

/// Vertical timeline: accent dot + line on the left, role details on the right.
class ExperienceSection extends StatelessWidget {
  const ExperienceSection({
    super.key,
    required this.experience,
    required this.earlyCareer,
    required this.education,
  });

  final List<Experience> experience;
  final String earlyCareer;
  final String education;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (var i = 0; i < experience.length; i++)
          _TimelineEntry(entry: experience[i], isLast: i == experience.length - 1),
        if (earlyCareer.isNotEmpty) ...[
          const SizedBox(height: 24),
          Text(earlyCareer, style: text.bodyMedium!.copyWith(color: AppColors.textMuted)),
        ],
        if (education.isNotEmpty) ...[
          const SizedBox(height: 12),
          Row(
            children: [
              const Icon(Icons.school_outlined, size: 18, color: AppColors.accent),
              const SizedBox(width: 8),
              Flexible(child: Text(education, style: text.bodyMedium)),
            ],
          ),
        ],
      ],
    );
  }
}

class _TimelineEntry extends StatelessWidget {
  const _TimelineEntry({required this.entry, required this.isLast});

  final Experience entry;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final meta = [entry.company, entry.location].where((s) => s.isNotEmpty).join('  ·  ');
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 28,
            child: Column(
              children: [
                const SizedBox(height: 6),
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: AppColors.accent.withValues(alpha: 0.4), blurRadius: 8),
                    ],
                  ),
                ),
                if (!isLast)
                  Expanded(child: Container(width: 2, color: AppColors.border)),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.role, style: text.titleLarge),
                  const SizedBox(height: 4),
                  Text(meta, style: text.bodyMedium!.copyWith(color: AppColors.accent)),
                  if (entry.period.isNotEmpty)
                    Text(entry.period, style: text.bodySmall),
                  if (entry.summary.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(entry.summary, style: text.bodyMedium),
                  ],
                  for (final h in entry.highlights)
                    Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(top: 2, right: 8),
                            child: Text('→', style: text.bodyMedium!.copyWith(color: AppColors.highlight)),
                          ),
                          Expanded(
                            child: Text(h, style: text.bodyMedium!.copyWith(color: AppColors.textMuted)),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

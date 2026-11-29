import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/tag_chip.dart';
import 'project_card.dart';

/// Featured project full width, the rest in a 2-column grid on desktop,
/// then a compact "More work" list.
class WorkSection extends StatelessWidget {
  const WorkSection({super.key, required this.projects, required this.moreWork});

  final List<Project> projects;
  final List<MoreWork> moreWork;

  static const _gap = 24.0;

  @override
  Widget build(BuildContext context) {
    final twoColumns = screenSizeOf(context) == ScreenSize.desktop;
    final text = Theme.of(context).textTheme;
    final featured = projects.where((p) => p.badge == 'Featured').toList();
    final rest = projects.where((p) => p.badge != 'Featured').toList();

    final children = <Widget>[
      for (final p in featured) ...[ProjectCard(project: p), const SizedBox(height: _gap)],
    ];
    if (twoColumns) {
      for (var i = 0; i < rest.length; i += 2) {
        children
          ..add(Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(child: ProjectCard(project: rest[i])),
              const SizedBox(width: _gap),
              Expanded(
                child: i + 1 < rest.length
                    ? ProjectCard(project: rest[i + 1])
                    : const SizedBox.shrink(),
              ),
            ],
          ))
          ..add(const SizedBox(height: _gap));
      }
    } else {
      for (final p in rest) {
        children
          ..add(ProjectCard(project: p))
          ..add(const SizedBox(height: _gap));
      }
    }

    if (moreWork.isNotEmpty) {
      children
        ..add(const SizedBox(height: 16))
        ..add(Text('More work', style: text.titleLarge))
        ..add(const SizedBox(height: 16))
        ..add(Wrap(
          spacing: 16,
          runSpacing: 16,
          children: [
            for (final m in moreWork)
              ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 340),
                child: Container(
                  padding: const EdgeInsets.all(18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(m.name, style: text.titleMedium),
                      const SizedBox(height: 6),
                      Text(m.description, style: text.bodySmall),
                      const SizedBox(height: 10),
                      Wrap(spacing: 6, runSpacing: 6, children: [for (final t in m.tags) TagChip(t)]),
                    ],
                  ),
                ),
              ),
          ],
        ));
    }

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: children);
  }
}

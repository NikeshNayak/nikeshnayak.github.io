import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../models/portfolio_content.dart';
import '../theme/app_colors.dart';
import '../widgets/hover_card.dart';
import '../widgets/link_button.dart';
import '../widgets/tag_chip.dart';

/// Case-study card: summary always visible, details behind "Read case study".
class ProjectCard extends StatefulWidget {
  const ProjectCard({super.key, required this.project});

  final Project project;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _expanded = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final text = Theme.of(context).textTheme;
    final animate = !MediaQuery.of(context).disableAnimations;

    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (p.badge.isNotEmpty) ...[
            _Badge(p.badge),
            const SizedBox(height: 14),
          ],
          Text(p.name, style: text.headlineSmall),
          if (p.subtitle.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(p.subtitle, style: text.bodyMedium!.copyWith(color: AppColors.textPrimary)),
          ],
          if (p.period.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(p.period, style: text.bodySmall),
          ],
          if (p.problem.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text(p.problem, style: text.bodyMedium!.copyWith(color: AppColors.textMuted)),
          ],
          if (p.tags.isNotEmpty) ...[
            const SizedBox(height: 16),
            Wrap(spacing: 8, runSpacing: 8, children: [for (final t in p.tags) TagChip(t)]),
          ],
          AnimatedSize(
            duration: animate ? const Duration(milliseconds: 250) : Duration.zero,
            curve: Curves.easeOut,
            alignment: Alignment.topCenter,
            child: _expanded ? _Details(project: p) : const SizedBox(width: double.infinity),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: () => setState(() => _expanded = !_expanded),
            style: TextButton.styleFrom(
              foregroundColor: AppColors.accent,
              padding: EdgeInsets.zero,
              textStyle: text.labelLarge,
            ),
            icon: Icon(_expanded ? Icons.expand_less : Icons.expand_more, size: 20),
            label: Text(_expanded ? 'Show less' : 'Read case study'),
          ),
        ],
      ),
    );
  }
}

class _Details extends StatelessWidget {
  const _Details({required this.project});

  final Project project;

  @override
  Widget build(BuildContext context) {
    final p = project;
    final text = Theme.of(context).textTheme;
    final hasLinks =
        p.playStoreUrl.isNotEmpty || p.appStoreUrl.isNotEmpty || p.websiteUrl.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (p.built.isNotEmpty) ...[
            Text('What I built', style: text.titleMedium),
            const SizedBox(height: 10),
            for (final b in p.built)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 9, right: 10),
                      child: Icon(Icons.circle, size: 6, color: AppColors.accent),
                    ),
                    Expanded(child: Text(b, style: text.bodyMedium)),
                  ],
                ),
              ),
          ],
          if (p.diagramAsset.isNotEmpty) ...[
            const SizedBox(height: 16),
            Text('How it fits together', style: text.titleMedium),
            const SizedBox(height: 12),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 800),
              child: SvgPicture.asset(
                p.diagramAsset,
                semanticsLabel: p.diagramAlt.isEmpty ? null : p.diagramAlt,
              ),
            ),
          ],
          if (p.result.isNotEmpty) ...[
            const SizedBox(height: 20),
            Text('Result', style: text.titleMedium),
            const SizedBox(height: 8),
            Text(p.result, style: text.bodyMedium),
          ],
          if (hasLinks) ...[
            const SizedBox(height: 20),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                LinkButton(label: 'Google Play', url: p.playStoreUrl, icon: Icons.android),
                LinkButton(label: 'App Store', url: p.appStoreUrl, icon: Icons.apple),
                LinkButton(label: 'Website', url: p.websiteUrl, icon: Icons.open_in_new),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  const _Badge(this.label);

  final String label;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: AppColors.highlight.withValues(alpha: 0.12),
          borderRadius: BorderRadius.circular(999),
          border: Border.all(color: AppColors.highlight.withValues(alpha: 0.6)),
        ),
        child: Text(
          label,
          style: Theme.of(context)
              .textTheme
              .labelMedium!
              .copyWith(color: AppColors.highlight, letterSpacing: 0.5),
        ),
      );
}

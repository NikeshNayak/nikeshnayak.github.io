import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/hover_card.dart';

/// Testimonial cards: bold pull-quote, full quote below, client name.
class TestimonialsSection extends StatelessWidget {
  const TestimonialsSection({super.key, required this.testimonials});

  final List<Testimonial> testimonials;

  static const _gap = 20.0;

  @override
  Widget build(BuildContext context) {
    final columns = switch (screenSizeOf(context)) {
      ScreenSize.desktop => 3,
      ScreenSize.tablet => 2,
      ScreenSize.mobile => 1,
    };
    return LayoutBuilder(
      builder: (context, c) {
        final width = (c.maxWidth - _gap * (columns - 1)) / columns;
        return Wrap(
          spacing: _gap,
          runSpacing: _gap,
          children: [
            for (final t in testimonials)
              SizedBox(width: width, child: _TestimonialCard(t)),
          ],
        );
      },
    );
  }
}

class _TestimonialCard extends StatelessWidget {
  const _TestimonialCard(this.t);

  final Testimonial t;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return HoverCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '“',
            style: text.displayMedium!.copyWith(color: AppColors.highlight, height: 0.9),
          ),
          if (t.pullQuote.isNotEmpty) ...[
            Text(t.pullQuote, style: text.titleMedium!.copyWith(height: 1.4)),
            const SizedBox(height: 12),
          ],
          Text('“${t.quote}”', style: text.bodySmall!.copyWith(height: 1.6)),
          const SizedBox(height: 20),
          Row(
            children: [
              _Avatar(t),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(t.name, style: text.titleSmall),
                    if (t.project.isNotEmpty)
                      Text(t.project, style: text.bodySmall!.copyWith(color: AppColors.accent)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Avatar extends StatelessWidget {
  const _Avatar(this.t);

  final Testimonial t;

  @override
  Widget build(BuildContext context) {
    final initials = t.name.split(' ').where((p) => p.isNotEmpty).map((p) => p[0]).take(2).join();
    return CircleAvatar(
      radius: 22,
      backgroundColor: AppColors.surfaceHigh,
      foregroundImage: t.photoAsset.isEmpty ? null : AssetImage(t.photoAsset),
      child: Text(
        initials,
        style: Theme.of(context).textTheme.labelLarge!.copyWith(color: AppColors.accent),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/link_button.dart';
import '../widgets/reveal_on_scroll.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key, required this.profile, required this.onContact});

  final Profile profile;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final size = screenSizeOf(context);
    final isDesktop = size == ScreenSize.desktop;
    final isMobile = size == ScreenSize.mobile;
    final text = Theme.of(context).textTheme;
    final align = isMobile ? CrossAxisAlignment.center : CrossAxisAlignment.start;
    final textAlign = isMobile ? TextAlign.center : TextAlign.start;

    final copy = Column(
      crossAxisAlignment: align,
      children: [
        Text(
          'Hi, I\'m',
          style: text.titleMedium!.copyWith(color: AppColors.textMuted),
        ),
        const SizedBox(height: 4),
        ShaderMask(
          blendMode: BlendMode.srcIn,
          shaderCallback: AppColors.heroGradient.createShader,
          child: Text(
            profile.name,
            textAlign: textAlign,
            style: (isMobile ? text.displaySmall : text.displayLarge)!
                .copyWith(color: Colors.white),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          [profile.title, profile.yearsLabel].where((s) => s.isNotEmpty).join(' · '),
          textAlign: textAlign,
          style: text.titleLarge!.copyWith(color: AppColors.textPrimary),
        ),
        const SizedBox(height: 20),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: Text(
            profile.pitch,
            textAlign: textAlign,
            style: (isMobile ? text.bodyLarge : text.headlineSmall!.copyWith(
                  fontFamily: 'Work Sans',
                  fontWeight: FontWeight.w400,
                  height: 1.45,
                ))!
                .copyWith(color: AppColors.textPrimary),
          ),
        ),
        const SizedBox(height: 20),
        Text(
          profile.coreStack.join('  ·  '),
          textAlign: textAlign,
          style: text.bodySmall!.copyWith(color: AppColors.accent),
        ),
        const SizedBox(height: 32),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          alignment: isMobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            LinkButton(
              label: 'Download résumé',
              url: profile.resumeUrl,
              primary: true,
              icon: Icons.download_rounded,
            ),
            AppButton(
              label: 'Get in touch',
              primary: profile.resumeUrl.isEmpty,
              icon: Icons.arrow_forward_rounded,
              onPressed: onContact,
            ),
          ],
        ),
      ],
    );

    final photo = _Photo(
      asset: profile.photoAsset,
      alt: 'Photo of ${profile.name}',
      diameter: isDesktop ? 240 : 160,
    );

    return Padding(
      padding: EdgeInsets.fromLTRB(
        pagePaddingOf(context),
        isMobile ? 40 : 96,
        pagePaddingOf(context),
        isMobile ? 32 : 56,
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: contentMaxWidth),
          child: RevealOnScroll(
            child: isDesktop
                ? Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: copy),
                      const SizedBox(width: 48),
                      photo,
                    ],
                  )
                : Column(
                    crossAxisAlignment: align,
                    children: [photo, const SizedBox(height: 32), copy],
                  ),
          ),
        ),
      ),
    );
  }
}

class _Photo extends StatelessWidget {
  const _Photo({required this.asset, required this.alt, required this.diameter});

  final String asset;
  final String alt;
  final double diameter;

  @override
  Widget build(BuildContext context) {
    if (asset.isEmpty) return const SizedBox.shrink();
    return Container(
      width: diameter,
      height: diameter,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: AppColors.heroGradient,
        boxShadow: [
          BoxShadow(
            color: AppColors.accent.withValues(alpha: 0.25),
            blurRadius: 60,
            spreadRadius: 4,
          ),
        ],
      ),
      child: ClipOval(
        // The photo is a transparent cut-out: a soft lit backdrop makes it
        // read as a studio portrait, and top alignment keeps the face in the
        // upper-middle of the circle instead of cropping the hair.
        child: DecoratedBox(
          key: const ValueKey('hero-photo-backdrop'),
          decoration: const BoxDecoration(
            gradient: RadialGradient(
              center: Alignment(0, -0.35),
              radius: 0.75,
              colors: [AppColors.border, AppColors.surface],
            ),
          ),
          child: Padding(
            padding: EdgeInsets.only(top: diameter * 0.01),
            child: Image.asset(
              asset,
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
              semanticLabel: alt,
            ),
          ),
        ),
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../models/portfolio_content.dart';
import '../theme/app_colors.dart';
import '../widgets/link_button.dart';

class ContactSection extends StatelessWidget {
  const ContactSection({super.key, required this.profile});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.border),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            AppColors.accent.withValues(alpha: 0.12),
            const Color(0xFF818CF8).withValues(alpha: 0.10),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (profile.availability.isNotEmpty) ...[
            Text(profile.availability, style: text.titleLarge),
            const SizedBox(height: 8),
          ],
          if (profile.contactNote.isNotEmpty) ...[
            Text(
              profile.contactNote,
              style: text.bodyMedium!.copyWith(color: AppColors.textMuted),
            ),
          ],
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              LinkButton(
                label: 'Email',
                url: profile.email.isEmpty ? '' : 'mailto:${profile.email}',
                primary: true,
                icon: Icons.mail_outline,
              ),
              LinkButton(label: 'LinkedIn', url: profile.linkedinUrl, icon: Icons.work_outline),
              LinkButton(label: 'GitHub', url: profile.githubUrl, icon: Icons.code),
              LinkButton(label: 'Upwork', url: profile.upworkUrl, icon: Icons.handshake_outlined),
            ],
          ),
          if (profile.email.isNotEmpty) ...[
            const SizedBox(height: 16),
            SelectableText(profile.email, style: text.bodySmall),
          ],
        ],
      ),
    );
  }
}

class Footer extends StatelessWidget {
  const Footer({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) => Container(
        padding: const EdgeInsets.symmetric(vertical: 28, horizontal: 20),
        decoration: const BoxDecoration(
          border: Border(top: BorderSide(color: AppColors.border)),
        ),
        child: Text(
          '© ${DateTime.now().year} $name  ·  Built with Flutter',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      );
}

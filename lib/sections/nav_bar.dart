import 'package:flutter/material.dart';

import '../responsive.dart';
import '../theme/app_colors.dart';
import '../widgets/link_button.dart';

/// (section id, label) pairs shown in the nav, in page order.
const navItems = [
  ('work', 'Work'),
  ('experience', 'Experience'),
  ('skills', 'Skills'),
  ('about', 'About'),
  ('contact', 'Contact'),
];

String _initials(String name) =>
    name.split(' ').where((p) => p.isNotEmpty).map((p) => p[0]).join();

/// Sticky top bar. Desktop shows inline links; smaller screens get a menu
/// button that opens the Scaffold's end drawer ([NavDrawer]).
class NavBar extends StatelessWidget {
  const NavBar({
    super.key,
    required this.name,
    required this.resumeUrl,
    required this.onNavigate,
  });

  final String name;
  final String resumeUrl;
  final void Function(String id) onNavigate;

  @override
  Widget build(BuildContext context) {
    final size = screenSizeOf(context);
    final text = Theme.of(context).textTheme;
    return Material(
      color: AppColors.surface.withValues(alpha: 0.95),
      child: Container(
        height: 68,
        decoration: const BoxDecoration(
          border: Border(bottom: BorderSide(color: AppColors.border)),
        ),
        padding: EdgeInsets.symmetric(horizontal: pagePaddingOf(context)),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: contentMaxWidth),
            child: Row(
              children: [
                InkWell(
                  borderRadius: BorderRadius.circular(8),
                  onTap: () => onNavigate('hero'),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 36,
                        height: 36,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          gradient: AppColors.heroGradient,
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          _initials(name),
                          style: text.titleSmall!.copyWith(color: AppColors.onAccent),
                        ),
                      ),
                      if (size != ScreenSize.mobile) ...[
                        const SizedBox(width: 12),
                        Text(name, style: text.titleMedium),
                      ],
                    ],
                  ),
                ),
                const Spacer(),
                if (size == ScreenSize.desktop) ...[
                  for (final (id, label) in navItems)
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: TextButton(
                        onPressed: () => onNavigate(id),
                        style: TextButton.styleFrom(
                          foregroundColor: AppColors.textMuted,
                          textStyle: text.labelLarge,
                        ),
                        child: Text(label),
                      ),
                    ),
                  const SizedBox(width: 12),
                  LinkButton(
                    label: 'Résumé',
                    url: resumeUrl,
                    primary: true,
                    icon: Icons.download_rounded,
                  ),
                ] else
                  Builder(
                    builder: (context) => IconButton(
                      tooltip: 'Menu',
                      icon: const Icon(Icons.menu, color: AppColors.textPrimary),
                      onPressed: () => Scaffold.of(context).openEndDrawer(),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class NavDrawer extends StatelessWidget {
  const NavDrawer({super.key, required this.resumeUrl, required this.onNavigate});

  final String resumeUrl;
  final void Function(String id) onNavigate;

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 260,
      child: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            for (final (id, label) in navItems)
              ListTile(
                title: Text(label, style: Theme.of(context).textTheme.titleMedium),
                onTap: () {
                  Navigator.of(context).pop();
                  onNavigate(id);
                },
              ),
            const SizedBox(height: 16),
            Align(
              alignment: Alignment.centerLeft,
              child: LinkButton(
                label: 'Download résumé',
                url: resumeUrl,
                primary: true,
                icon: Icons.download_rounded,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

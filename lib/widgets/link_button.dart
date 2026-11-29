import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../theme/app_colors.dart';

Future<void> openLink(String url) async {
  try {
    await launchUrl(Uri.parse(url), webOnlyWindowName: '_blank');
  } catch (_) {
    // A link that cannot open must never crash the page.
  }
}

/// Button that opens [url]. Renders nothing when [url] is empty, so optional
/// links in the content file never produce dead buttons.
class LinkButton extends StatelessWidget {
  const LinkButton({
    super.key,
    required this.label,
    required this.url,
    this.primary = false,
    this.icon,
  });

  final String label;
  final String url;
  final bool primary;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    if (url.isEmpty) return const SizedBox.shrink();
    return AppButton(
      label: label,
      primary: primary,
      icon: icon,
      onPressed: () => openLink(url),
    );
  }
}

/// Shared button look for links and in-page actions.
class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.primary = false,
    this.icon,
  });

  final String label;
  final VoidCallback onPressed;
  final bool primary;
  final IconData? icon;

  @override
  Widget build(BuildContext context) {
    final style = ButtonStyle(
      padding: const WidgetStatePropertyAll(
        EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      ),
      shape: WidgetStatePropertyAll(
        RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
      textStyle: WidgetStatePropertyAll(Theme.of(context).textTheme.labelLarge),
      backgroundColor: WidgetStateProperty.resolveWith(
        (s) => primary
            ? (s.contains(WidgetState.hovered)
                ? AppColors.accentStrong
                : AppColors.accent)
            : (s.contains(WidgetState.hovered)
                ? AppColors.surfaceHigh
                : Colors.transparent),
      ),
      foregroundColor: WidgetStatePropertyAll(
        primary ? AppColors.onAccent : AppColors.textPrimary,
      ),
      side: WidgetStatePropertyAll(
        primary ? BorderSide.none : const BorderSide(color: AppColors.border),
      ),
    );
    final text = Text(label);
    return icon == null
        ? TextButton(style: style, onPressed: onPressed, child: text)
        : TextButton.icon(
            style: style,
            onPressed: onPressed,
            icon: Icon(icon, size: 18),
            label: text,
          );
  }
}

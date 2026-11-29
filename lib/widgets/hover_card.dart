import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Card surface that lifts 4px and brightens its border on hover.
class HoverCard extends StatefulWidget {
  const HoverCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(24),
  });

  final Widget child;
  final EdgeInsetsGeometry padding;

  @override
  State<HoverCard> createState() => _HoverCardState();
}

class _HoverCardState extends State<HoverCard> {
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final animate = !MediaQuery.of(context).disableAnimations;
    return MouseRegion(
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() => _hover = false),
      child: AnimatedContainer(
        duration: animate ? const Duration(milliseconds: 180) : Duration.zero,
        curve: Curves.easeOut,
        transform: Matrix4.translationValues(0, _hover ? -4 : 0, 0),
        padding: widget.padding,
        decoration: BoxDecoration(
          color: _hover ? AppColors.surfaceHigh : AppColors.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: _hover ? AppColors.accent.withValues(alpha: 0.5) : AppColors.border,
          ),
        ),
        child: widget.child,
      ),
    );
  }
}

import 'package:flutter/material.dart';

import '../theme/jz_theme_tokens.dart';
import '../tokens/jz_radius.dart';
import '../tokens/jz_spacing.dart';

enum JzBadgeVariant { neutral, success, warning, danger, info }

/// Compact text status. Color is supplementary; the label remains explicit.
class JzBadge extends StatelessWidget {
  const JzBadge({
    required this.label,
    this.variant = JzBadgeVariant.neutral,
    super.key,
  });

  final String label;
  final JzBadgeVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final tokens = JzThemeTokens.of(context);
    final (background, foreground) = switch (variant) {
      JzBadgeVariant.neutral => (
          tokens.surfaceSubtle,
          theme.colorScheme.onSurface,
        ),
      JzBadgeVariant.success => (
          tokens.success.withValues(alpha: 0.12),
          tokens.success,
        ),
      JzBadgeVariant.warning => (
          tokens.warning.withValues(alpha: 0.12),
          tokens.warning,
        ),
      JzBadgeVariant.danger => (
          tokens.danger.withValues(alpha: 0.12),
          tokens.danger,
        ),
      JzBadgeVariant.info => (
          tokens.info.withValues(alpha: 0.12),
          tokens.info,
        ),
    };

    return Semantics(
      label: label,
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: JzSpacing.sm,
          vertical: JzSpacing.xs,
        ),
        decoration: BoxDecoration(
          color: background,
          borderRadius: BorderRadius.circular(JzRadius.pill),
        ),
        child: Text(
          label,
          style: theme.textTheme.labelSmall?.copyWith(
            color: foreground,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}

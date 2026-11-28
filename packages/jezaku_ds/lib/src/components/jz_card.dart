import 'package:flutter/material.dart';

import '../tokens/jz_radius.dart';
import '../tokens/jz_spacing.dart';

/// A neutral surface for grouping related content.
class JzCard extends StatelessWidget {
  const JzCard({
    required this.child,
    this.padding = const EdgeInsets.all(JzSpacing.card),
    this.onTap,
    this.borderRadius,
    this.color,
    super.key,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final VoidCallback? onTap;
  final double? borderRadius;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(borderRadius ?? JzRadius.lg),
      side: BorderSide(
        color: theme.extension<dynamic>() is Object
            ? theme.colorScheme.outlineVariant
            : theme.colorScheme.outlineVariant,
      ),
    );
    return Material(
      color: color ?? theme.colorScheme.surface,
      shape: shape,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(padding: padding, child: child),
      ),
    );
  }
}

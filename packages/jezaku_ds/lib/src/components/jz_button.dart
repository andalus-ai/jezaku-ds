import 'package:flutter/material.dart';

import '../tokens/jz_radius.dart';
import '../tokens/jz_spacing.dart';

enum JzButtonVariant { primary, secondary, outline, text, destructive }

enum JzButtonSize { small, medium, large }

/// A themed action button with consistent sizing and semantic variants.
class JzButton extends StatelessWidget {
  const JzButton({
    required this.label,
    required this.onPressed,
    this.variant = JzButtonVariant.primary,
    this.size = JzButtonSize.medium,
    this.leading,
    this.trailing,
    this.isLoading = false,
    this.expand = false,
    super.key,
  });

  final String label;
  final VoidCallback? onPressed;
  final JzButtonVariant variant;
  final JzButtonSize size;
  final Widget? leading;
  final Widget? trailing;
  final bool isLoading;
  final bool expand;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final destructive = variant == JzButtonVariant.destructive;
    final foreground = destructive ? colors.error : colors.primary;
    final background = variant == JzButtonVariant.primary
        ? colors.primary
        : destructive
            ? colors.error
            : Colors.transparent;

    final style = ButtonStyle(
      minimumSize: WidgetStatePropertyAll<Size>(_minimumSize),
      padding: WidgetStatePropertyAll<EdgeInsetsGeometry>(_padding),
      shape: WidgetStatePropertyAll<OutlinedBorder>(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(JzRadius.md),
        ),
      ),
      foregroundColor: WidgetStatePropertyAll<Color>(
        variant == JzButtonVariant.primary ||
                variant == JzButtonVariant.destructive
            ? colors.onPrimary
            : foreground,
      ),
      backgroundColor: WidgetStatePropertyAll<Color>(background),
      side: WidgetStatePropertyAll<BorderSide>(
        variant == JzButtonVariant.outline
            ? BorderSide(color: colors.outline)
            : BorderSide.none,
      ),
    );

    final children = <Widget>[
      if (isLoading)
        SizedBox.square(
          dimension: 16,
          child: CircularProgressIndicator(
            strokeWidth: 2,
            color: variant == JzButtonVariant.primary ||
                    variant == JzButtonVariant.destructive
                ? colors.onPrimary
                : foreground,
          ),
        )
      else if (leading != null)
        leading!,
      if (isLoading || leading != null) const SizedBox(width: JzSpacing.sm),
      Flexible(child: Text(label, maxLines: 1, overflow: TextOverflow.ellipsis)),
      if (trailing != null) ...[
        const SizedBox(width: JzSpacing.sm),
        trailing!,
      ],
    ];

    final buttonChild = Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: children,
    );

    final VoidCallback? callback = isLoading ? null : onPressed;
    final Widget button;
    if (variant == JzButtonVariant.text) {
      button = TextButton(
        onPressed: callback,
        style: style.copyWith(backgroundColor: const WidgetStatePropertyAll(Colors.transparent)),
        child: buttonChild,
      );
    } else if (variant == JzButtonVariant.outline ||
        variant == JzButtonVariant.secondary) {
      button = OutlinedButton(
        onPressed: callback,
        style: style.copyWith(
          backgroundColor: WidgetStatePropertyAll<Color>(
            variant == JzButtonVariant.secondary
                ? colors.secondaryContainer
                : Colors.transparent,
          ),
          foregroundColor: WidgetStatePropertyAll<Color>(
            variant == JzButtonVariant.secondary
                ? colors.onSecondaryContainer
                : colors.primary,
          ),
        ),
        child: buttonChild,
      );
    } else {
      button = ElevatedButton(
        onPressed: callback,
        style: style,
        child: buttonChild,
      );
    }

    return SizedBox(
      width: expand ? double.infinity : null,
      child: button,
    );
  }

  Size get _minimumSize => switch (size) {
        JzButtonSize.small => const Size(0, 36),
        JzButtonSize.medium => const Size(0, 44),
        JzButtonSize.large => const Size(0, 52),
      };

  EdgeInsets get _padding => switch (size) {
        JzButtonSize.small =>
          const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        JzButtonSize.medium =>
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        JzButtonSize.large =>
          const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      };
}

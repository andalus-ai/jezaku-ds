import 'package:material_ui/material_ui.dart';

import '../tokens/jz_spacing.dart';

/// Reusable empty-state presentation. The caller owns the action and its logic.
class JzEmptyState extends StatelessWidget {
  const JzEmptyState({
    required this.title,
    this.description,
    this.icon,
    this.action,
    super.key,
  });

  final String title;
  final String? description;
  final Widget? icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(JzSpacing.xxl),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            IconTheme(
              data: IconThemeData(
                size: 40,
                color: theme.colorScheme.onSurfaceVariant,
              ),
              child: icon ?? const Icon(Icons.inbox_outlined),
            ),
            const SizedBox(height: JzSpacing.lg),
            Text(
              title,
              textAlign: TextAlign.center,
              style: theme.textTheme.titleMedium,
            ),
            if (description != null) ...[
              const SizedBox(height: JzSpacing.sm),
              Text(
                description!,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
            if (action != null) ...[
              const SizedBox(height: JzSpacing.xl),
              action!,
            ],
          ],
        ),
      ),
    );
  }
}

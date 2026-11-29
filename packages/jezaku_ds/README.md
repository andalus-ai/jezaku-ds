# jezaku_ds

Core Flutter design-system package for Jezaku and future Andalus AI applications.

## Install (monorepo development)

```yaml
dependencies:
  jezaku_ds:
    path: ../jezaku-ds/packages/jezaku_ds
```

Adjust the relative path to match the consuming application's checkout layout. A published Git/tag dependency will be documented when release automation is established.

## Usage

```dart
import 'package:material_ui/material_ui.dart';
import 'package:jezaku_ds/jezaku_ds.dart';

MaterialApp(
  theme: JzTheme.light(),
  darkTheme: JzTheme.dark(),
  themeMode: ThemeMode.system,
  home: Scaffold(
    body: Padding(
      padding: const EdgeInsets.all(JzSpacing.screen),
      child: JzCard(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const JzBadge(label: 'Ready', variant: JzBadgeVariant.success),
            const SizedBox(height: JzSpacing.md),
            const Text('Explore nearby'),
            JzButton(label: 'Explore', onPressed: () {}),
          ],
        ),
      ),
    ),
  ),
);
```

This package is pre-1.0. Expect API refinement as the end-user app and admin console adopt it.

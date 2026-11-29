# JzDS Agent Instructions

These rules apply to this repository.

## Product boundaries
- This repository owns the reusable Jezaku Design System (JzDS), not Jezaku product workflows.
- The core package is `packages/jezaku_ds`. It must remain independent of ARCore, backend APIs, routing, Riverpod, and application-specific domain models.
- Spatial/AR presentation belongs in the optional `jezaku_ds_ar` package and must depend on core, never vice versa.
- Keep components composable, theme-aware, accessible, and documented.

## Engineering
1. Inspect package manifests, public exports, implementation, tests, and docs before changing APIs.
2. Preserve Dart >=3.2 compatibility unless a documented decision changes it.
3. Prefer Material 3 primitives and Flutter SDK APIs; avoid unnecessary dependencies. Import Material from `package:material_ui/material_ui.dart`, never `package:flutter/material.dart`: the two define distinct types, and the consuming apps use `material_ui`, so a `flutter/material` `ThemeData` or `ThemeExtension` cannot be installed on their `MaterialApp`.
4. Use semantic tokens. Do not introduce arbitrary per-component styling when a token exists.
5. Components should expose useful customization without leaking implementation details.
6. Include loading, disabled, error, empty, focus, and text-scaling behavior where relevant.
7. Avoid product-specific language, network calls, analytics, permissions, or persistence in this package.
8. Treat public exports as API. Document breaking changes and migration paths.

## Validation
Run from `packages/jezaku_ds`:
```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze
flutter test
```

Run package example and consuming-app checks when available. Never claim checks passed unless they were run.

# Theming

JzDS uses Material 3 from `package:material_ui` as its compatibility and accessibility foundation (applications must use `material_ui` too: its `ThemeData` and `ThemeExtension` are different types from `package:flutter/material.dart`'s), with a Jz semantic theme extension for roles not represented by Material's ColorScheme.

Apply a theme at the application root:

```dart
MaterialApp(
  theme: JzTheme.light(),
  darkTheme: JzTheme.dark(),
  themeMode: ThemeMode.system,
)
```

Use semantic tokens in components. Avoid reading raw palette values in application screens. Apps may customize the seed color through the theme factory while retaining the shared semantic roles.

The initial palette is intentionally neutral with a restrained indigo seed. Brand calibration and formal contrast review are part of the next design review before a stable release.

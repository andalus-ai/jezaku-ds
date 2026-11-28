# Theming

JzDS uses Flutter Material 3 as its compatibility and accessibility foundation, with a Jz semantic theme extension for roles not represented by Material's ColorScheme.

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

# JzDS Architecture

## Goals
JzDS is the shared presentation foundation for Jezaku's Flutter end-user app, admin console, and future first-party clients. It centralizes visual language and interaction primitives while leaving product behavior in consuming applications.

## Package boundaries

```text
packages/
  jezaku_ds/       # tokens, themes, application components, layout primitives
  jezaku_ds_ar/    # optional AR/spatial overlays; depends on jezaku_ds
```

The initial release implements only `jezaku_ds`. The AR package is a planned extension point, not a dependency of core.

### Core owns
- Semantic color, spacing, radius, elevation, and typography tokens.
- Light/dark Material 3 themes and theme extensions.
- Reusable controls, surfaces, inputs, feedback, and layout primitives.
- Accessibility and component behavior contracts.

### Applications own
- Navigation, routing, screen composition, state management, API integration.
- Domain entities, permission flows, business rules, and product copy.
- App-specific branding decisions beyond the shared theme configuration.

### Spatial extension owns
- AR labels, markers, panels, reticles, spatial action affordances, and readability treatments.
- Camera-aware presentation and spatial interaction patterns.
- No AR engine lifecycle, tracking, placement authority, or safety policy.

## Dependency direction

`jezaku_ds_ar -> jezaku_ds` and `jezaku app/admin -> jezaku_ds`. Core must not import any consumer or AR package.

## Compatibility
Initial minimum Dart SDK follows the current Jezaku application constraint: >=3.2.0 <4.0.0. Avoid Dart language features introduced after that baseline.

## API policy
- Public symbols use the `Jz` prefix.
- Package import: `package:jezaku_ds/jezaku_ds.dart`.
- Prefer named parameters, immutable configuration, semantic variants, and sensible defaults.
- Export supported APIs through the package barrel; internal implementation files are not API.
- Keep APIs pre-1.0 until usage across the Jezaku app and admin console is validated.

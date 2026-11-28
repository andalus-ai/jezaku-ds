# Jezaku Design System (JzDS)

A reusable Flutter design system for Jezaku applications and future Andalus AI products.

JzDS provides accessible design tokens, themes, and composable UI primitives. The core package is independent of Jezaku product workflows, backend services, state-management frameworks, and AR runtimes.

## Packages

- `jezaku_ds`: platform-neutral Flutter design tokens, themes, and application UI components.
- `jezaku_ds_ar`: planned optional spatial/AR presentation components built on top of `jezaku_ds`.

## Component showcase

Run the interactive example in [packages/jezaku_ds/example](packages/jezaku_ds/example/README.md) to review components in light and dark themes.

## Development

See [AGENTS.md](AGENTS.md), [architecture](docs/architecture.md), [component guidelines](docs/component-guidelines.md), and the [showcase and adoption plan](docs/showcase-and-adoption.md).

## Compatibility

The initial package targets Dart `>=3.2.0 <4.0.0`, matching the current Jezaku Flutter application constraint. Flutter SDK compatibility is validated through CI.

## Status

The package is pre-1.0. Public APIs are expected to evolve before the first stable release.
